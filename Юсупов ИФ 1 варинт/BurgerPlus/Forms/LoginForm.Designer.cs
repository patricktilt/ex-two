namespace BurgerPlus.Forms
{
    partial class LoginForm
    {
        private System.ComponentModel.IContainer components = null;
        private System.Windows.Forms.Label lblTitle;
        private System.Windows.Forms.Label lblLogin;
        private System.Windows.Forms.TextBox txtLogin;
        private System.Windows.Forms.Label lblPassword;
        private System.Windows.Forms.TextBox txtPassword;
        private System.Windows.Forms.Button btnLogin;
        private System.Windows.Forms.GroupBox gbCaptcha;
        private System.Windows.Forms.PictureBox pbCaptcha1;
        private System.Windows.Forms.PictureBox pbCaptcha2;
        private System.Windows.Forms.PictureBox pbCaptcha3;
        private System.Windows.Forms.PictureBox pbCaptcha4;
        private System.Windows.Forms.Button btnResetCaptcha;

        protected override void Dispose(bool disposing)
        {
            if (disposing && (components != null))
            {
                components.Dispose();
            }

            base.Dispose(disposing);
        }

        private void InitializeComponent()
        {
            this.lblTitle = new System.Windows.Forms.Label();
            this.lblLogin = new System.Windows.Forms.Label();
            this.txtLogin = new System.Windows.Forms.TextBox();
            this.lblPassword = new System.Windows.Forms.Label();
            this.txtPassword = new System.Windows.Forms.TextBox();
            this.btnLogin = new System.Windows.Forms.Button();
            this.gbCaptcha = new System.Windows.Forms.GroupBox();
            this.pbCaptcha1 = new System.Windows.Forms.PictureBox();
            this.pbCaptcha2 = new System.Windows.Forms.PictureBox();
            this.pbCaptcha3 = new System.Windows.Forms.PictureBox();
            this.pbCaptcha4 = new System.Windows.Forms.PictureBox();
            this.btnResetCaptcha = new System.Windows.Forms.Button();
            this.gbCaptcha.SuspendLayout();
            ((System.ComponentModel.ISupportInitialize)(this.pbCaptcha1)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.pbCaptcha2)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.pbCaptcha3)).BeginInit();
            ((System.ComponentModel.ISupportInitialize)(this.pbCaptcha4)).BeginInit();
            this.SuspendLayout();

            this.lblTitle.AutoSize = true;
            this.lblTitle.Font = new System.Drawing.Font("Segoe UI", 14F, System.Drawing.FontStyle.Bold);
            this.lblTitle.Location = new System.Drawing.Point(24, 20);
            this.lblTitle.Name = "lblTitle";
            this.lblTitle.Size = new System.Drawing.Size(247, 25);
            this.lblTitle.TabIndex = 0;
            this.lblTitle.Text = "ООО \"Бургер плюс\" - вход";

            this.lblLogin.AutoSize = true;
            this.lblLogin.Location = new System.Drawing.Point(26, 66);
            this.lblLogin.Name = "lblLogin";
            this.lblLogin.Size = new System.Drawing.Size(41, 15);
            this.lblLogin.TabIndex = 1;
            this.lblLogin.Text = "Логин";

            this.txtLogin.Location = new System.Drawing.Point(112, 63);
            this.txtLogin.Name = "txtLogin";
            this.txtLogin.Size = new System.Drawing.Size(220, 23);
            this.txtLogin.TabIndex = 2;

            this.lblPassword.AutoSize = true;
            this.lblPassword.Location = new System.Drawing.Point(26, 102);
            this.lblPassword.Name = "lblPassword";
            this.lblPassword.Size = new System.Drawing.Size(49, 15);
            this.lblPassword.TabIndex = 3;
            this.lblPassword.Text = "Пароль";

            this.txtPassword.Location = new System.Drawing.Point(112, 99);
            this.txtPassword.Name = "txtPassword";
            this.txtPassword.Size = new System.Drawing.Size(220, 23);
            this.txtPassword.TabIndex = 4;
            this.txtPassword.UseSystemPasswordChar = true;

            this.btnLogin.Location = new System.Drawing.Point(112, 391);
            this.btnLogin.Name = "btnLogin";
            this.btnLogin.Size = new System.Drawing.Size(220, 32);
            this.btnLogin.TabIndex = 5;
            this.btnLogin.Text = "Войти";
            this.btnLogin.UseVisualStyleBackColor = true;
            this.btnLogin.Click += new System.EventHandler(this.btnLogin_Click);

            this.gbCaptcha.Controls.Add(this.pbCaptcha1);
            this.gbCaptcha.Controls.Add(this.pbCaptcha2);
            this.gbCaptcha.Controls.Add(this.pbCaptcha3);
            this.gbCaptcha.Controls.Add(this.pbCaptcha4);
            this.gbCaptcha.Controls.Add(this.btnResetCaptcha);
            this.gbCaptcha.Location = new System.Drawing.Point(29, 145);
            this.gbCaptcha.Name = "gbCaptcha";
            this.gbCaptcha.Size = new System.Drawing.Size(394, 226);
            this.gbCaptcha.TabIndex = 6;
            this.gbCaptcha.TabStop = false;
            this.gbCaptcha.Text = "Капча-пазл: поменяйте фрагменты местами";

            this.pbCaptcha1.Location = new System.Drawing.Point(20, 26);
            this.pbCaptcha1.Name = "pbCaptcha1";
            this.pbCaptcha1.Size = new System.Drawing.Size(80, 80);
            this.pbCaptcha1.TabIndex = 0;
            this.pbCaptcha1.TabStop = false;

            this.pbCaptcha2.Location = new System.Drawing.Point(106, 26);
            this.pbCaptcha2.Name = "pbCaptcha2";
            this.pbCaptcha2.Size = new System.Drawing.Size(80, 80);
            this.pbCaptcha2.TabIndex = 1;
            this.pbCaptcha2.TabStop = false;

            this.pbCaptcha3.Location = new System.Drawing.Point(20, 112);
            this.pbCaptcha3.Name = "pbCaptcha3";
            this.pbCaptcha3.Size = new System.Drawing.Size(80, 80);
            this.pbCaptcha3.TabIndex = 2;
            this.pbCaptcha3.TabStop = false;

            this.pbCaptcha4.Location = new System.Drawing.Point(106, 112);
            this.pbCaptcha4.Name = "pbCaptcha4";
            this.pbCaptcha4.Size = new System.Drawing.Size(80, 80);
            this.pbCaptcha4.TabIndex = 3;
            this.pbCaptcha4.TabStop = false;

            this.btnResetCaptcha.Location = new System.Drawing.Point(220, 84);
            this.btnResetCaptcha.Name = "btnResetCaptcha";
            this.btnResetCaptcha.Size = new System.Drawing.Size(140, 32);
            this.btnResetCaptcha.TabIndex = 4;
            this.btnResetCaptcha.Text = "Сбросить капчу";
            this.btnResetCaptcha.UseVisualStyleBackColor = true;
            this.btnResetCaptcha.Click += new System.EventHandler(this.btnResetCaptcha_Click);

            this.AcceptButton = this.btnLogin;
            this.AutoScaleDimensions = new System.Drawing.SizeF(7F, 15F);
            this.AutoScaleMode = System.Windows.Forms.AutoScaleMode.Font;
            this.ClientSize = new System.Drawing.Size(454, 451);
            this.Controls.Add(this.gbCaptcha);
            this.Controls.Add(this.btnLogin);
            this.Controls.Add(this.txtPassword);
            this.Controls.Add(this.lblPassword);
            this.Controls.Add(this.txtLogin);
            this.Controls.Add(this.lblLogin);
            this.Controls.Add(this.lblTitle);
            this.Font = new System.Drawing.Font("Segoe UI", 9F);
            this.MinimumSize = new System.Drawing.Size(470, 490);
            this.Name = "LoginForm";
            this.StartPosition = System.Windows.Forms.FormStartPosition.CenterScreen;
            this.Text = "ООО \"Бургер плюс\" - авторизация";
            this.gbCaptcha.ResumeLayout(false);
            ((System.ComponentModel.ISupportInitialize)(this.pbCaptcha1)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.pbCaptcha2)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.pbCaptcha3)).EndInit();
            ((System.ComponentModel.ISupportInitialize)(this.pbCaptcha4)).EndInit();
            this.ResumeLayout(false);
            this.PerformLayout();
        }
    }
}
