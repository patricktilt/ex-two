namespace BurgerPlus.Models
{
    public class Customer
    {
        public int CustomerId { get; set; }
        public string CustomerCode { get; set; }
        public string CustomerName { get; set; }
        public string INN { get; set; }
        public string Address { get; set; }
        public string Phone { get; set; }
        public bool IsSalesman { get; set; }
        public bool IsBuyer { get; set; }
    }
}
