import 'package:flutter/material.dart';

void main() {
  runApp(const FashionApp());
}

////////////////////////////////////////////////////////////
/// ROOT APP
////////////////////////////////////////////////////////////

class FashionApp extends StatelessWidget {
  const FashionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}

////////////////////////////////////////////////////////////
/// MODEL PRODUK
////////////////////////////////////////////////////////////

class Product {
  final String name;
  final int price;
  final String image;

  Product(this.name, this.price, this.image);
}

List<Product> cart = [];

////////////////////////////////////////////////////////////
/// LOGIN PAGE
////////////////////////////////////////////////////////////

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.lightBlueAccent],
          ),
        ),
        child: Center(
          child: Card(
            elevation: 10,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.shopping_bag, size: 80, color: Colors.blue),
                  const SizedBox(height: 20),
                  const Text(
                    "Fashion Store",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  const TextField(
                    decoration: InputDecoration(
                      labelText: "Username",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 15),

                  const TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: "Password",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      minimumSize: const Size(double.infinity, 45),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const MainPage()),
                      );
                    },
                    child: const Text("Login"),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// MAIN PAGE (BOTTOM NAVIGATION)
////////////////////////////////////////////////////////////

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int index = 0;

  final pages = [const HomePage(), const CartPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        selectedItemColor: Colors.blue,
        onTap: (value) {
          setState(() {
            index = value;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: "Produk"),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Keranjang",
          ),
        ],
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// HOME PAGE (GRIDVIEW PRODUK)
////////////////////////////////////////////////////////////

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Product> products = [
    Product(
      "T-Shirt",
      120000,
      "https://cdn-icons-png.flaticon.com/128/1867/1867646.png",
    ),

    Product(
      "Dress",
      250000,
      "https://cdn-icons-png.flaticon.com/128/2390/2390064.png",
    ),

    Product(
      "Sneakers",
      350000,
      "https://cdn-icons-png.flaticon.com/128/2741/2741289.png",
    ),

    Product(
      "Hoodie",
      200000,
      "https://cdn-icons-png.flaticon.com/128/1785/1785275.png",
    ),

    Product(
      "Jeans",
      180000,
      "https://cdn-icons-png.flaticon.com/128/6483/6483003.png",
    ),
  ];

  List<Product> filteredProduct = [];

  @override
  void initState() {
    filteredProduct = products;
    super.initState();
  }

  void searchProduct(String text) {
    setState(() {
      filteredProduct = products
          .where(
            (product) =>
                product.name.toLowerCase().contains(text.toLowerCase()),
          )
          .toList();
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fashion Store"),
        backgroundColor: Colors.blue,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [
            ////////////////////////////////////////////////////
            /// SEARCH BAR
            ////////////////////////////////////////////////////
            TextField(
              onChanged: searchProduct,
              decoration: InputDecoration(
                hintText: "Cari pakaian...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            const SizedBox(height: 20),

            ////////////////////////////////////////////////////
            /// GRIDVIEW PRODUK
            ////////////////////////////////////////////////////
            Expanded(
              child: GridView.builder(
                itemCount: filteredProduct.length,

                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 0.75,
                ),

                itemBuilder: (context, index) {
                  final product = filteredProduct[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailPage(product: product),
                        ),
                      );
                    },

                    child: Card(
                      elevation: 6,

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: Padding(
                        padding: const EdgeInsets.all(10),

                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.network(product.image, height: 90),

                            const SizedBox(height: 10),

                            Text(
                              product.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              "Rp ${product.price}",
                              style: const TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 10),

                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue,
                              ),

                              onPressed: () {
                                cart.add(product);

                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "${product.name} ditambahkan",
                                    ),
                                  ),
                                );
                              },

                              child: const Text("Beli"),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// DETAIL PAGE
////////////////////////////////////////////////////////////

class DetailPage extends StatelessWidget {
  final Product product;

  const DetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.name), backgroundColor: Colors.blue),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            Image.network(product.image, height: 200),

            const SizedBox(height: 20),

            Text(
              product.name,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              "Rp ${product.price}",
              style: const TextStyle(fontSize: 22, color: Colors.blue),
            ),

            const Spacer(),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                minimumSize: const Size(double.infinity, 50),
              ),

              onPressed: () {
                cart.add(product);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Produk masuk keranjang")),
                );
              },

              child: const Text("Tambah ke Keranjang"),
            ),
          ],
        ),
      ),
    );
  }
}

////////////////////////////////////////////////////////////
/// CART PAGE
////////////////////////////////////////////////////////////

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  int totalPrice() {
    int total = 0;
    for (var product in cart) {
      total += product.price;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang Belanja"),
        backgroundColor: Colors.blue,
      ),

      body: cart.isEmpty
          ? const Center(child: Text("Keranjang kosong"))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.length,

                    itemBuilder: (context, index) {
                      final product = cart[index];

                      return ListTile(
                        leading: Image.network(product.image, width: 50),

                        title: Text(product.name),

                        subtitle: Text("Rp ${product.price}"),
                      );
                    },
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    children: [
                      Text(
                        "Total: Rp ${totalPrice()}",
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          minimumSize: const Size(double.infinity, 50),
                        ),

                        onPressed: () {
                          showDialog(
                            context: context,

                            builder: (_) => AlertDialog(
                              title: const Text("Sukses"),

                              content: const Text("Pembelian berhasil!"),

                              actions: [
                                TextButton(
                                  onPressed: () {
                                    cart.clear();
                                    Navigator.pop(context);
                                  },

                                  child: const Text("OK"),
                                ),
                              ],
                            ),
                          );
                        },

                        child: const Text("Checkout"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
