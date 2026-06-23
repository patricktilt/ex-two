using System;
using System.Data;
using System.Data.SqlClient;
using System.Windows.Forms;
using BurgerPlus.Services;

namespace BurgerPlus.Forms
{
    public partial class AdminForm : Form
    {
        public AdminForm()
        {
            InitializeComponent();
            cmbRole.Items.Add("Администратор");
            cmbRole.Items.Add("Пользователь");
            cmbRole.SelectedIndex = 1;
            LoadUsers();
        }

        private void LoadUsers()
        {
            string query = "SELECT UserId, Login, Password, Role, IsBlocked, FailedAttempts FROM dbo.Users ORDER BY UserId";
            dgvUsers.DataSource = DatabaseService.GetDataTable(query);
        }

        private void btnAddUser_Click(object sender, EventArgs e)
        {
            string login = txtLogin.Text.Trim();
            string password = txtPassword.Text.Trim();
            string role = cmbRole.Text;

            if (string.IsNullOrWhiteSpace(login) || string.IsNullOrWhiteSpace(password) || string.IsNullOrWhiteSpace(role))
            {
                MessageBox.Show("Заполните логин, пароль и роль", "Ошибка ввода", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            object count = DatabaseService.ExecuteScalar(
                "SELECT COUNT(*) FROM dbo.Users WHERE Login = @login",
                new SqlParameter("@login", login));

            if (Convert.ToInt32(count) > 0)
            {
                MessageBox.Show("Пользователь с таким логином уже существует", "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            DatabaseService.ExecuteNonQuery(
                "INSERT INTO dbo.Users (Login, Password, Role, IsBlocked, FailedAttempts) VALUES (@login, @password, @role, 0, 0)",
                new SqlParameter("@login", login),
                new SqlParameter("@password", password),
                new SqlParameter("@role", role));

            MessageBox.Show("Пользователь добавлен", "Готово", MessageBoxButtons.OK, MessageBoxIcon.Information);
            LoadUsers();
        }

        private void btnUpdateUser_Click(object sender, EventArgs e)
        {
            if (dgvUsers.CurrentRow == null)
            {
                MessageBox.Show("Выберите пользователя", "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            int userId = Convert.ToInt32(dgvUsers.CurrentRow.Cells["UserId"].Value);
            string password = txtPassword.Text.Trim();
            string role = cmbRole.Text;

            if (string.IsNullOrWhiteSpace(password) || string.IsNullOrWhiteSpace(role))
            {
                MessageBox.Show("Заполните пароль и роль", "Ошибка ввода", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            DatabaseService.ExecuteNonQuery(
                "UPDATE dbo.Users SET Password = @password, Role = @role WHERE UserId = @userId",
                new SqlParameter("@password", password),
                new SqlParameter("@role", role),
                new SqlParameter("@userId", userId));

            MessageBox.Show("Данные пользователя изменены", "Готово", MessageBoxButtons.OK, MessageBoxIcon.Information);
            LoadUsers();
        }

        private void btnUnblockUser_Click(object sender, EventArgs e)
        {
            if (dgvUsers.CurrentRow == null)
            {
                MessageBox.Show("Выберите пользователя", "Ошибка", MessageBoxButtons.OK, MessageBoxIcon.Warning);
                return;
            }

            int userId = Convert.ToInt32(dgvUsers.CurrentRow.Cells["UserId"].Value);

            DatabaseService.ExecuteNonQuery(
                "UPDATE dbo.Users SET IsBlocked = 0, FailedAttempts = 0 WHERE UserId = @userId",
                new SqlParameter("@userId", userId));

            MessageBox.Show("Пользователь разблокирован", "Готово", MessageBoxButtons.OK, MessageBoxIcon.Information);
            LoadUsers();
        }

        private void dgvUsers_SelectionChanged(object sender, EventArgs e)
        {
            if (dgvUsers.CurrentRow == null)
            {
                return;
            }

            txtLogin.Text = dgvUsers.CurrentRow.Cells["Login"].Value.ToString();
            txtPassword.Text = dgvUsers.CurrentRow.Cells["Password"].Value.ToString();
            cmbRole.Text = dgvUsers.CurrentRow.Cells["Role"].Value.ToString();
        }

        private void btnRefresh_Click(object sender, EventArgs e)
        {
            LoadUsers();
        }
    }
}
