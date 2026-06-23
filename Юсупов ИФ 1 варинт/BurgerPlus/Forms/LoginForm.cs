using System;
using System.Data.SqlClient;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Windows.Forms;
using BurgerPlus.Services;

namespace BurgerPlus.Forms
{
    public partial class LoginForm : Form
    {
        private PictureBox selectedPictureBox;

        public LoginForm()
        {
            InitializeComponent();
            LoadCaptchaImages();
        }

        private void btnLogin_Click(object sender, EventArgs e)
        {
            string login = txtLogin.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(login) || string.IsNullOrWhiteSpace(password))
            {
                MessageBox.Show(
                    "Поля Логин и Пароль обязательны для заполнения",
                    "Ошибка ввода",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Warning);
                return;
            }

            try
            {
                using (SqlConnection connection = DatabaseService.GetConnection())
                {
                    connection.Open();

                    string query = "SELECT UserId, Password, Role, IsBlocked FROM dbo.Users WHERE Login = @login";
                    SqlCommand command = new SqlCommand(query, connection);
                    command.Parameters.AddWithValue("@login", login);

                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        if (!reader.Read())
                        {
                            MessageBox.Show(
                                "Вы ввели неверный логин или пароль. Пожалуйста проверьте ещё раз введенные данные",
                                "Ошибка авторизации",
                                MessageBoxButtons.OK,
                                MessageBoxIcon.Error);
                            return;
                        }

                        int userId = Convert.ToInt32(reader["UserId"]);
                        string dbPassword = reader["Password"].ToString();
                        string role = reader["Role"].ToString();
                        bool isBlocked = Convert.ToBoolean(reader["IsBlocked"]);

                        if (isBlocked)
                        {
                            MessageBox.Show(
                                "Вы заблокированы. Обратитесь к администратору",
                                "Блокировка",
                                MessageBoxButtons.OK,
                                MessageBoxIcon.Error);
                            return;
                        }

                        if (password != dbPassword)
                        {
                            reader.Close();
                            IncreaseFailedAttempts(userId);
                            MessageBox.Show(
                                "Вы ввели неверный логин или пароль. Пожалуйста проверьте ещё раз введенные данные",
                                "Ошибка авторизации",
                                MessageBoxButtons.OK,
                                MessageBoxIcon.Error);
                            return;
                        }

                        if (!IsCaptchaCorrect())
                        {
                            reader.Close();
                            IncreaseFailedAttempts(userId);
                            MessageBox.Show(
                                "Капча собрана неверно",
                                "Ошибка капчи",
                                MessageBoxButtons.OK,
                                MessageBoxIcon.Error);
                            return;
                        }

                        reader.Close();
                        ResetFailedAttempts(userId);

                        MessageBox.Show(
                            "Вы успешно авторизовались",
                            "Авторизация",
                            MessageBoxButtons.OK,
                            MessageBoxIcon.Information);

                        OpenFormByRole(role);
                    }
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show(
                    "Возникла ошибка при подключении к базе данных: " + ex.Message,
                    "Ошибка",
                    MessageBoxButtons.OK,
                    MessageBoxIcon.Error);
            }
        }

        private void IncreaseFailedAttempts(int userId)
        {
            string query = @"
                UPDATE dbo.Users
                SET FailedAttempts = FailedAttempts + 1
                WHERE UserId = @userId;

                UPDATE dbo.Users
                SET IsBlocked = 1
                WHERE UserId = @userId AND FailedAttempts >= 3;";

            DatabaseService.ExecuteNonQuery(query, new SqlParameter("@userId", userId));
        }

        private void ResetFailedAttempts(int userId)
        {
            string query = "UPDATE dbo.Users SET FailedAttempts = 0 WHERE UserId = @userId";
            DatabaseService.ExecuteNonQuery(query, new SqlParameter("@userId", userId));
        }

        private void OpenFormByRole(string role)
        {
            if (role == "Администратор")
            {
                new AdminForm().Show();
            }
            else
            {
                new UserForm().Show();
            }

            Hide();
        }

        private void LoadCaptchaImages()
        {
            PictureBox[] boxes = { pbCaptcha1, pbCaptcha2, pbCaptcha3, pbCaptcha4 };
            string[] shuffledOrder = { "2", "3", "1", "4" };

            for (int i = 0; i < boxes.Length; i++)
            {
                string imagePath = Path.Combine(Application.StartupPath, "Images", shuffledOrder[i] + ".png");
                if (File.Exists(imagePath))
                {
                    boxes[i].Image = Image.FromFile(imagePath);
                }

                boxes[i].Tag = shuffledOrder[i];
                boxes[i].SizeMode = PictureBoxSizeMode.Zoom;
                boxes[i].BorderStyle = BorderStyle.FixedSingle;
                boxes[i].Click += CaptchaPictureBox_Click;
            }
        }

        private void CaptchaPictureBox_Click(object sender, EventArgs e)
        {
            PictureBox currentPictureBox = (PictureBox)sender;

            if (selectedPictureBox == null)
            {
                selectedPictureBox = currentPictureBox;
                selectedPictureBox.BorderStyle = BorderStyle.Fixed3D;
                return;
            }

            Image tempImage = selectedPictureBox.Image;
            object tempTag = selectedPictureBox.Tag;

            selectedPictureBox.Image = currentPictureBox.Image;
            selectedPictureBox.Tag = currentPictureBox.Tag;

            currentPictureBox.Image = tempImage;
            currentPictureBox.Tag = tempTag;

            selectedPictureBox.BorderStyle = BorderStyle.FixedSingle;
            selectedPictureBox = null;
        }

        private bool IsCaptchaCorrect()
        {
            string[] currentOrder =
            {
                pbCaptcha1.Tag.ToString(),
                pbCaptcha2.Tag.ToString(),
                pbCaptcha3.Tag.ToString(),
                pbCaptcha4.Tag.ToString()
            };

            string[] correctOrder = { "1", "2", "3", "4" };
            return currentOrder.SequenceEqual(correctOrder);
        }

        private void btnResetCaptcha_Click(object sender, EventArgs e)
        {
            selectedPictureBox = null;
            LoadCaptchaImages();
        }
    }
}
