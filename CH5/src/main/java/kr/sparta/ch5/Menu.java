package kr.sparta.ch5;

public class Menu {
    private Long id;
    private String name;
    private String spicy;
    private int price;

    public Menu() {
    }

    public Menu(Long id, String name, String spicy, int price) {
        this.id = id;
        this.name = name;
        this.spicy = spicy;
        this.price = price;
    }

    public Menu(String name, String spicy, int price) {
        this.name = name;
        this.spicy = spicy;
        this.price = price;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getSpicy() {
        return spicy;
    }

    public void setSpicy(String spicy) {
        this.spicy = spicy;
    }

    public int getPrice() {
        return price;
    }

    public void setPrice(int price) {
        this.price = price;
    }

    @Override
    public String toString() {
        return "Menu{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", spicy='" + spicy + '\'' +
                ", price=" + price +
                '}';
    }
}
