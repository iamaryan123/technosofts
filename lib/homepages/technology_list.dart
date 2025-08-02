class TechnologyModel {
  String image;
  String text;

  TechnologyModel({required this.image, required this.text});
}

String getTechnology(String name) {
  return "assets/technologies/$name.jpg";
}

List<TechnologyModel> technologies = [
  TechnologyModel(image: getTechnology("flutter"), text: "Flutter"),
  TechnologyModel(image: getTechnology("angular"), text: "Angular"),
  TechnologyModel(image: getTechnology("react"), text: "React"),
  TechnologyModel(image: getTechnology("magento"), text: "Magento"),
  TechnologyModel(image: getTechnology("shopify"), text: "Shopify"),
  TechnologyModel(image: getTechnology("wocommerce"), text: "Woo-Commerce"),
  TechnologyModel(image: getTechnology("laravel"), text: "Laravel"),
  TechnologyModel(image: getTechnology("dotnet"), text: "Dot-Net"),
  TechnologyModel(image: getTechnology("android"), text: "Android"),
  TechnologyModel(image: getTechnology("ios"), text: "IOS"),
  TechnologyModel(image: getTechnology("ai"), text: "Illustrator"),
  TechnologyModel(image: getTechnology("ps"), text: "Photoshop"),
  TechnologyModel(image: getTechnology("wordpress"), text: "WordPress"),
  TechnologyModel(image: getTechnology("php"), text: "PHP"),
  TechnologyModel(image: getTechnology("html"), text: "Html"),
  TechnologyModel(image: getTechnology("css"), text: "CSS"),
  TechnologyModel(image: getTechnology("js"), text: "JavaScript"),
];
