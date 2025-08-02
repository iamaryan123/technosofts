class PortfolioInfo {
  final String position;
  final String name;
  final String? iconImage;
  final String? titleHeading;

  final String description;
  PortfolioInfo({
    required this.position,
    this.titleHeading,
    required this.name,
    this.iconImage,
    required this.description,
  });
}

Map<String, List<PortfolioInfo>> groupPortfolioItems(
    List<PortfolioInfo> items) {
  Map<String, List<PortfolioInfo>> groupedItems = {};
  for (var item in items) {
    groupedItems.putIfAbsent(item.titleHeading ?? '', () => []).add(item);
  }
  return groupedItems;
}

List<PortfolioInfo> portfolioitem = [
 
  
  
  
  
  
  
  
  

  // PortfolioInfo(
  //   titleHeading: 'Services Provider Websites:',
  //   position: 'https://reachtheglobe.co.uk/',
  //   name: 'Rich the Globe',
  //   description:
  //       "Reach the Globe was expertly crafted by TechnoSofts, offering top-notch services in Content Marketing, Social Media Marketing, Web Development, and SEO Optimization. The website features a sleek, responsive design with structured content and optimized meta tags for enhanced search engine visibility. With a focus on functionality and aesthetics, it empowers businesses to connect with a global audience effectively.",
  // ),

  

  // PortfolioInfo(
  //   titleHeading: 'Services Provider Websites:',
  //   position: 'https://zainabinstitute.net/',
  //   name: 'Zainab Institute',
  //   description:
  //       "Zainab Institute was brought to life by TechnoSofts' experts, offering exceptional education services including Professional Courses, Short Diplomas, and Language Programs tailored to empower learners. The website is designed with a modern, responsive layout that ensures a user-friendly experience across all devices. With structured content, optimized meta tags, and relevant keywords, the platform enhances visibility and accessibility, making quality education more reachable for everyone.",
  // ),

 

  // PortfolioInfo(
  //   titleHeading: 'Services Provider Websites:',
  //   position: 'https://epsy.repairfixer.online/',
  //   name: 'Epsy Hub',
  //   description:
  //       "Epsy hub was skillfully crafted by TechnoSofts, offering premium Device Repair Services for mobiles, tablets, laptops, and other electronic devices. The website is dedicated to providing hassle-free repair solutions for individuals and businesses, ensuring their devices are restored to optimal performance. Designed with a responsive layout and an intuitive interface, the platform makes it easy for users to book repair services and track progress. Enriched with well-structured content and SEO-optimized meta tags, EPSY RepairFixer ensures maximum online visibility, making reliable repair services accessible to everyone.",
  // ),
  PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://projacketmaker.com/',
    name: 'Pro Jacket Maker',
    description:
        "Our experts designed and developed Pro Jacket Maker for you to customize your perfect jacket. Utilize their state-of-the-art 3D Live Builder to customize your dream leather jacket and create a fashion statement that's truly yours. The website was made user-friendly and quite responsive.",
  ),
  PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://limeleather.com/',
    name: 'Lime Leather',
    description:
        "Lime Leather represents our finest creation, introducing an e-commerce store filled with exquisite leather products including jackets, bags, and more, all crafted with meticulous stitching and attention to detail. TechnoSofts ensured high-quality images and detailed product descriptions are supported by optimized performance through caching and a scalable framework to accommodate future growth, ensuring a top-notch experience tailored to the client's needs.",
  ),
  PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://umarsaith.com/',
    name: 'Umar Saith',
    description:
        "We designed and developed Umar Saith – US sports which facilitates customized sports uniform. They specialize in creating high-quality athletic apparel. TechnoSofts experts structured content with meta tags and keywords for improved search engine visibility with interactive elements and high-quality images and detailed product views enhance the visual appeal and facilitate informed purchasing decisions.",
  ),
  PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://jacketshome.com/',
    name: 'Jackets Home',
    description:
        "We designed and developed a website for export of all kind of Jackets specially Hollywood movies jackets and netflix tv series jackets, throughout the globe. In the website visitors can order online a specific product/s via an inquiry form to the site admin. Website is developed in WordPress WooCommerce platform with responsively and eye-catchy design.",
  ),

  PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://abdulmz.com/',
    name: 'Abdul MZ',
    description:
        "We designed and developed Abdul MZ that provides a store full of Leather Products, Fitness Wear, Casual Wear, serving a global clientele. They are one of the leading manufacturers and exporters. The website was designed with a user-friendly interference by our keen experts.",
  ),
  PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://www.proboxingequipment.com/',
    name: 'Pro Boxing Equipment',
    description:
        "At TechnoSofts, we are proud to share our latest achievement. We designed and developed a website for Pro Boxing Equipment, offering a wide selection of punching dummies, punching bags, boxing gloves, boxing rings, and more. Visitors can explore and order products online through an inquiry form to the site admin. Our experts built the website to accommodate future growth and increased user traffic.",
  ),
  PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://www.proboxingstore.com',
    name: 'Pro Boxing Store',
    description:
        "We created a website for Pro Boxing Store that offers a wide variety of boxing gear, including punching dummies, bags, gloves, rings, and stands. Customers can even order custom punching bags. The site is easy to use, with a simple form to place inquiries, and it looks great on all devices.",
  ),
  PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://fightingoutlet.com/',
    name: 'Fighting Outlet',
    description:
        "Fighting Outlet is a website designed by TechnoSofts with hard work and dedication. It has a smooth design that are easy to use   and everything on the website works perfectly. This website includes products from boxing gloves to training equipment apparel & gear all are high standards quality.",
  ),
   PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://decentricemill.com/',
    name: 'Decent Rice Mills',
    description:
        "Decent Rice Mill was started by our skilled team to provide high-quality rice tailored to what customers want. They focus on quality and innovation. TechnoSofts made sure the website works well on desktops, tablets, and phones.",
  ),
  PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://fvprolearn.com/',
    name: 'FV Pro Learn',
    description:
        "TechnoSofts is excited to introduce the FV Pro Learn website. This project is part of Food Vision Inc., and it aims to improve the food business with helpful learning tools. We worked hard to create a great design that matches their goal of quality and excellence.",
  ),
  PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://greenridgeknives.com',
    name: 'Green Ridge Knives',
    description:
        "We designed and developed a website for export of all kind of Jackets specially Hollywood movies jackets and netflix tv series jackets, throughout the globe. In the website visitors can order online a specific product/s via an inquiry form to the site admin. Website is developed in WordPress WooCommerce platform with responsively and eye-catchy design.",
  ),
  PortfolioInfo(
    titleHeading: 'E-Commerce Shopping Stores:',
    position: 'https://fitnessfirst.pk/',
    name: 'Fitness First',
    description:
        "Fitness First is one of our finest developed e-commerce store. They specialize in providing playground equipment facilities that create safe and enriching environments for people of all ages. It was created by our keen experts to incorporate our client’s needs by utilizing a robust Content Management System for easy updates and maintenance.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://garmentsexporting.com/',
    name: 'Garments Exporting',
    description:
        "We created the website for Garment Exporting Hub, which offers high-quality clothing for athletes, horse riders, and outdoor lovers. At TechnoSofts, we built a strong platform that shows off their wide range of garments. The site is designed to work smoothly on any device, has an easy-to-use online store for shopping, and is optimized to help people find it easily online.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://valenoproducts.com/',
    name: 'Valeno Products',
    description:
        "We developed the website for Valeno Surgical Products, showcasing their high-quality surgical tools. Our team at TechnoSofts highlighted Valeno's commitment to excellence and innovation. The site features their extensive range of precision instruments, emphasizing quality and affordability, with a responsive design and user-friendly navigation to enhance the user experience.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://agile-sports.com/',
    name: 'Agile Sports',
    description:
        "One of the finest websites of TechnoSofts if Agile Sports. They specialize in both knitted and woven products using materials like Polyester, Cotton, and Nylon, with features such as Dry-Fit, Cool-max, and UV-Protection. TechnoSofts made sure the website is interactive, responsive and provides a quality experience for the user.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://nextaint.com',
    name: 'Nextaint',
    description:
        "Nextaint was designed by TechnoSofts to highlight its premium Sportswear, Casual Wear, and Fitness Apparel. The website features a modern, responsive design with optimized content and meta tags for improved visibility. Combining style and functionality, Nextaint provides an exceptional online experience, reflecting the brand's dedication to quality and innovation.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://www.beneluxwears.com/',
    name: 'Benelux Wears',
    description:
        "The TechnoSofts team proudly developed the website for Benelux Wears, a leading manufacturer of Sports Uniforms, Gloves, Motorbike Suits, Martial Arts Uniforms, Textile Pants, and Casual Wear. The website is fully responsive, ensuring an optimal user experience across all devices. With a modern and visually appealing design, it effectively showcases Benelux Wears' diverse product range while reflecting their commitment to quality and innovation in the sports and apparel industry.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://activeflyco.com/',
    name: 'Activefly',
    description:
        "Activefly was orchestrated and brought into existence by our experts. They are dedicated to crafting custom-designed Boxing, Martial Arts, Active Wear, and Sportswear tailored to customers' unique specifications. The TechnoSofts team developed the website responsively with an awesome design and structured content, including meta tags and keywords for improved search engine visibility.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://clingsports.com',
    name: 'Cling Sports',
    description:
        "We developed and designed Cling Sports which is an e-commerce store that exhibits all kinds of sports wears, boxing equipment and martial arts gears with the finest quality. Built on the WordPress Woo Commerce platform, the website features a responsive and visually appealing design that enhances the overall shopping experience.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://muaajindustries.com',
    name: 'Muaaj Industries',
    description:
        "We've Started a sophisticated website dedicated to Muaaj Industries Layouted to Ease seamless access to a wide array of products including Active Wear Sports Wear and Fashion Wear to Fitness Wear Boxing Equipment and Martial Arts gear. technosofts ensured Operator-friendly sailing and amenable plan for complete devices.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://neatstichindustry.com/',
    name: 'Neat Stitch Industry',
    description:
        "TechnoSofts proudly developed the website for Neat Stitch Industry, a leading manufacturer of high-quality Sportswear, Fitness Wear, Casual Wear, Jackets, and Accessories. The site combines a modern, user-friendly layout with responsive functionality, providing an excellent experience across all devices. It effectively highlights Neat Stitch Industry’s dedication to superior craftsmanship and innovation, making it a standout platform in the sports and apparel market.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://shabbirhussainindustry.com/',
    name: 'Shabbir Hussain Industry',
    description:
        "Shabbir Hussain Industry is up and running, thanks to our hardworking team. We make and export a wide range of products like sportswear, martial arts gear, casual clothes, leather items, and caps. Our website, built by TechnoSofts, is super easy to use and designed to grow with our business as we move forward.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://airasportswear.com/',
    name: 'Aira Sports',
    description:
        "Aira Sports was orchestrated and brought into existence by our experts. They are dedicated to crafting custom-designed sportswear such as sports uniforms, casual wear, fitness wear, and more, tailored to customers' unique specifications. The TechnoSofts team developed the website responsively with an awesome design and structured content, including meta tags and keywords for improved search engine visibility.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://prefersports.com/',
    name: 'Prefer Sports',
    description:
        "We are pleased to introduce our newly launched website devised for Prefer Sports to exhibit equipment of boxing, martial arts, karate and fitness wear, football, hosiery items, Brazilian -Jiu -jitsu. Their aim is to develop a low-cost product that meets the purpose for which the item is used. TechnoSofts made use of all technical aspects to ensure maximum functionality, fast and responsive product.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://doveenterprisesco.com/',
    name: 'Dove Enterprises',
    description:
        "We crafted the website for Dove Enterprises, a leading manufacturer of premium Sportswear, Fitness Wear, and Casual Wear. The platform is designed to reflect their commitment to quality and innovation, featuring an intuitive layout and a diverse product range. With advanced development tools, the website delivers a seamless user experience while enhancing Dove Enterprises’ online presence in the apparel market.",
  ),
  PortfolioInfo(
    titleHeading: 'Sports Wear Projects:',
    position: 'https://newnecessarysports.us/',
    name: 'New Necessary Sports',
    description:
        "One of our finest creation is New Necessary Sports that exhibits all kind of sports Wears, boxing equipment and martial art gears. You can inquire about all kinds of details at their website. It has a smooth design that are easy to use and everything on the website works perfectly.",
  ),
  PortfolioInfo(
        titleHeading: 'Sports Wear Projects:',
    position: 'https://nizasportsusa.com/',
    name: 'Niza Sports',
    description:
        "We designed and developed Niza Sports, an online store offering a diverse selection of sportswear, fitness apparel, and custom team uniforms, all crafted to the highest quality standards. Powered by the WordPress WooCommerce platform, the website features a responsive, visually striking design that provides an exceptional shopping experience on any device.",
  ),
  
  
  PortfolioInfo(
        titleHeading: 'Surgical Websites:',
    position: 'https://www.beluxsurgical.com/',
    name: 'Belux Surgical',
    description:
        "Our expert team at TechnoSofts developed the Belux Surgical Instruments website, showcasing a diverse range of premium surgical instruments. Belux specializes in the design, development, and manufacture of high-quality stainless steel instruments. We leveraged advanced technologies and tools to craft this robust and user-friendly online platform.",
  ),
  PortfolioInfo(
    titleHeading: 'Surgical Websites:',
    position: 'https://airaimpex.com/',
    name: 'Aira Impex',
    description:
        "At TechnoSofts, we created and designed an attractive website for Aira Impex, a Manufacturer and Exporter of the highest quality dental, surgical, and specialized stainless-steel products. The site features a stunning online presence and a responsive layout, ensuring an engaging user experience. TechnoSofts has designed and developed this platform to meet your needs with ease and style.",
  ),
  PortfolioInfo(
    titleHeading: 'Surgical Websites:',
    position: 'https://provetind.com',
    name: 'Provetind',
    description:
        "We developed the website for Provet Industries, a leading manufacturer and exporter of Veterinary Instruments, Surgical Instruments, and Animal Healthcare Products. The website highlights Provet Industries’ dedication to innovation and quality, offering a comprehensive product catalog with a modern, user-friendly design. Built with advanced web technologies, the platform ensures a seamless browsing experience, reflecting the company’s global reputation for excellence in veterinary and surgical solutions.",
  ),
  PortfolioInfo(
    titleHeading: 'Surgical Websites:',
    position: 'https://agileindustries.com/',
    name: 'Agile Industries',
    description:
        "We built the website for Agile Industries, a big manufacturer that makes safe, high-quality dental, surgical, veterinary, and beauty care tools. At TechnoSofts, we worked hard to create a site that really shows off Agile Industries' focus on quality. The site is easy to use, with a wide range of products on display, and it not only looks good but also highlights the company's strong reputation.",
  ),

  PortfolioInfo(
    titleHeading: 'Surgical Websites:',
    position: 'https://apollo-surgical.com/',
    name: 'Apollo Surgical',
    description:
        "We developed the website for Apollo surgical, a trusted manufacturer of high-quality Surgical, Dental, Manicure, Veterinary Instruments, and Jewelry Tools. The site features an organized product catalog and modern, user-friendly design, showcasing Apollo Surgical commitment to quality and innovation. At TechnoSofts, we used advanced technologies to build a responsive and seamless platform.",
  ),
  PortfolioInfo(
    titleHeading: 'Surgical Websites:',
    position: 'https://caremed-instruments.com/',
    name: 'Caremed Instruments',
    description:
        "We developed the website for Caremed Instruments, a leading manufacturer of reliable, high-quality dental, surgical, veterinary, and beauty care tools. At TechnoSofts, we designed a platform that effectively showcases Caremed Instruments' commitment to excellence. The website features an intuitive layout, a comprehensive product catalog, and a design that reflects the company's trusted reputation in the industry.",
  ),
  PortfolioInfo(
    titleHeading: 'Surgical Websites:',
    position: 'https://anhiindustries.com/',
    name: 'Anhi Industries',
    description:
        "We designed and developed the website for Anhi Industries, a renowned provider of premium Surgical, Dental, Manicure and Veterinary Instruments. The website combines a sleek design with an intuitive product catalog, showcasing Anhi Industries' commitment to precision and quality. Leveraging cutting-edge technologies, TechnoSofts delivered a responsive and professional platform to elevate their digital presence.",
  ),
  
  
  PortfolioInfo(
    titleHeading: 'Medical Website:',
    position: 'https://medilabdls.com/',
    name: 'Medi Lab Diagnostics',
    description:
        "We developed the website for MediLab Diagnostics, a trusted provider of advanced medical and laboratory diagnostic equipment. The platform showcases a wide range of innovative healthcare solutions, designed with an intuitive layout and responsive interface. Built with modern web technologies, the website reflects MediLab’s commitment to quality, precision, and excellence in the medical diagnostics industry.",
  ),
  PortfolioInfo(
    titleHeading: 'Medical Website:',
    position: 'https://epsyhub.net/',
    name: 'ePsy Hub',
    description:
        "TechnoSofts proudly developed epsy Hub, an innovative therapy-focused platform connecting individuals with expert therapists and mental health professionals. The website offers personalized therapy sessions and resources to enhance mental well-being and promote balanced living. Built with a responsive design and intuitive interface, epsy Hub ensures seamless navigation and optimized performance. With structured content, search engine optimization, and secure functionality, the platform provides a smooth and accessible experience across all devices.",
  ),
  PortfolioInfo(
    titleHeading: 'Education Websites:',
    position: 'https://zainabinstitute.net/',
    name: 'Zainab Institute',
    description:
        "Zainab Institute was brought to life by TechnoSofts experts, offering exceptional education services including Professional Courses, Short Diplomas, and Language Programs tailored to empower learners. The website is designed with a modern, responsive layout that ensures a user-friendly experience across all devices. With structured content, optimized meta tags, and relevant keywords, the platform enhances visibility and accessibility, making quality education more reachable for everyone.",
  ),
  PortfolioInfo(
    titleHeading: 'Education Websites:',
    position: 'https://technotrainings.com/',
    name: 'Techno Trainings',
    description:
        "We developed and designed the website for Techno Trainings, an educational platform offering a wide range of courses, including Web Development, Graphic Designing, Digital Marketing, and more. The site features an intuitive and modern design with a user-friendly interface, ensuring a seamless learning experience. Built with advanced technologies, it effectively showcases Techno Trainings' commitment to providing high-quality education and empowering individuals with the skills needed to excel in today’s digital world.",
  ),
  PortfolioInfo(
    titleHeading: 'Technology Websites:',
    position: 'https://reachtheglobe.co.uk/',
    name: 'Reach the Globe',
    description:
        "We developed and designed the website for Reach the Globe, a consultancy firm focused on providing tailored solutions in international education, immigration, and career development. Designed and developed by TechnoSofts, the website offers a responsive, user-friendly interface with a modern aesthetic, ensuring seamless access across all devices. The platform reflects Reach the Globe’s commitment to delivering exceptional consultancy services with professionalism and reliability.",
  ),
  PortfolioInfo(
    titleHeading: 'Tourism Websites:',
    position: 'https://ohayotravels.net/',
    name: 'Ohayo Travels',
    description:
        "TechnoSofts proudly designed and developed the website for Ohayo Travels, a leading travel agency specializing in personalized travel planning, tour packages, and global destination services. The website features a modern, responsive design that ensures seamless navigation across all devices. With an intuitive layout and visually appealing elements, the platform highlights Ohayo Travels' dedication to delivering unforgettable travel experiences tailored to individual preferences.",
  ),
   PortfolioInfo(
    titleHeading: "Marketplaces:",
    position: 'https://alielectronic.repairfixer.online',
    name: 'Ali Electric Store',
    description:
        "We designed and developed a website for Ali Electric Store, an online marketplace specializing in electronics with a wide range of quality products. The site offers electronics like home appliances, mobile phones, laptops, smart gadgets, and more. Customers can easily browse and purchase through a user-friendly interface. Built on WordPress WooCommerce, the website features a responsive design, secure payment options, advanced filtering, and a streamlined checkout process.",
  ),
  PortfolioInfo(
    titleHeading: "Marketplaces:",
    position:
        'https://play.google.com/store/apps/details?id=com.technosoft.alleSeller',
    name: 'Alle Distribucion Buyer',
    description:
        "Alongside the website for Alle Distribucion, we developed a mobile app to provide shopping experience on the go. The Alle Distribucion app, available on both iOS and Android platforms, with the online grocery marketplace, offering users the same range of products, including fresh fruits and vegetables, cereals, dairy products, frozen foods, pet supplies, household cleaning items, and toys for kids.",
  ),
  PortfolioInfo(
    titleHeading: "Marketplaces:",
    position:
        'https://play.google.com/store/apps/details?id=com.technosoft.alledriver',
    name: 'Alle Distribucion Driver',
    description:
        "Alle Distribucion Driver is incorporated by TechnoSofts’ experts that ensures proper monitoring of your orders such as those pending, processing or completed history. The Alle Distribucion driver is available on both iOS and Android platforms. Our experts made sure to provide a user-friendly interference and top-notch quality with secure hosting.",
  ),
  PortfolioInfo(
    titleHeading: 'SEO Projects:',
    position: 'https://www.proboxingequipment.com/',
    name: 'Pro Boxing Equipment',
    description:
        "At TechnoSofts, we are proud to share our latest achievement. We designed and developed a website for Pro Boxing Equipment, offering a wide selection of punching dummies, punching bags, boxing gloves, boxing rings, and more. Visitors can explore and order products online through an inquiry form to the site admin. Our experts built the website to accommodate future growth and increased user traffic.",
  ),
  PortfolioInfo(
    titleHeading: 'SEO Projects:',
    position: 'https://www.proboxingstore.com',
    name: 'Pro Boxing Store',
    description:
        "We created a website for Pro Boxing Store that offers a wide variety of boxing gear, including punching dummies, bags, gloves, rings, and stands. Customers can even order custom punching bags. The site is easy to use, with a simple form to place inquiries, and it looks great on all devices.",
  ),
  PortfolioInfo(
    titleHeading: 'SEO Projects:',
    position: 'https://fightingoutlet.com/',
    name: 'Fighting Outlet',
    description:
        "Fighting Outlet is a website designed by TechnoSofts with hard work and dedication. It has a smooth design that are easy to use   and everything on the website works perfectly. This website includes products from boxing gloves to training equipment apparel & gear all are high standards quality.",
  ),
  PortfolioInfo(
    titleHeading: 'Services Provider Websites:',
    position: 'https://siccsaudi.com/',
    name: 'SICC Saudi',
    description:
        """ One of the outstanding projects is the website we made for SICC. SICC is a company that helps with plant operations, project management, technical support, rental heavy equipment, and many other industrial services. These services include electrical and instrumentation work, civil work, piping and fabrication, and mechanical and rotating work. At TechnoSofts, we worked very hard to design and develop this website, making sure it shows what SICC can do in the construction, oil and gas, and petrochemical industries. We are very proud to have design a website that highlights SICC's services and provides a great user experience.""",
  ),
  PortfolioInfo(
    titleHeading: 'Services Provider Websites:',
    position: 'https://aagmes.com.pk/',
    name: 'AAGMES GROUP OF EXPERTS',
    description:
        "We work on a big project that we developed a website for AA&GM Engineering Answer (Pvt) Ltd. this website highlights their expertness inch electric automatic and home plan cover services such as arsenic plan Problem facility help and care of electro-mechanical systems and Webs. Our team at TechnoSofts dedicated significant effort and hard work to Layout and develop this website.",
  ),
  PortfolioInfo(
    titleHeading: 'Services Provider Websites:',
    position: 'https://highpeaksest.com/',
    name: 'High Peaksest',
    description:
        "The TechnoSofts team designed and developed the website for High Peaksest, a trusted provider of innovative engineering and construction solutions. Specializing in project management, structural design, and sustainable development, High Peaksest is committed to delivering excellence in every project. Crafted with a modern and responsive design, the website offers seamless navigation and an intuitive user experience across all devices. The platform effectively showcases High Peaksest expertise, dedication to quality, and focus on building lasting partnerships.",
  ),
  PortfolioInfo(
    titleHeading: 'Services Provider Websites:',
    position: 'https://malathplus.com',
    name: 'Malath plus',
    description:
        "We designed and developed a sophisticated website dedicated to Malath Plus. It’s a Saudi-based creative agency specializing in brand development, concept creation, and strategic planning. Contact them through their website for any inquiry. It has a smooth design that are easy to use and everything on the website works perfectly.",
  ),

  PortfolioInfo(
    titleHeading: 'Services Provider Websites:',
    position: 'https://repairgenious.com',
    name: 'Repair Genious',
    description:
        "We crafted a professional website for the Repair Genius. Their services include carpentry, painting, AC repair, plumbing, handyman services, moving, electrical work, AutoCAD drafting and hydraulic system fixing.",
  ),
   PortfolioInfo(
    titleHeading: 'Services Provider Websites:',
    position: 'https://badartransport.com/',
    name: 'Badar Transport',
    description:
        "We have developed the Badar Transport website, a platform dedicated to providing top-tier transportation and logistics services. This user-friendly website showcases their comprehensive fleet and logistics solutions, tailored to meet diverse client needs. With a modern, responsive design and intuitive navigation, the site ensures seamless access to information, enabling customers to connect effortlessly with Badar Transport for reliable and efficient services.",
  ),
  PortfolioInfo(
    titleHeading: 'Logistics websites:',
    position: 'https://flinklogisticsint.com/',
    name: 'Flink Logistics',
    description:
        "We designed and developed the website for Flink Logistics International, a trusted provider of global logistics and supply chain solutions. The site highlights their expertise in freight forwarding, warehousing, and transportation services, offering a user-friendly interface and streamlined navigation. Built with modern web technologies, the platform ensures seamless accessibility, showcasing Flink Logistics’ dedication to efficiency, reliability, and customer satisfaction.",
  ),
  PortfolioInfo(
    titleHeading: 'Auto Websites:',
    position: 'https://kazucoltd.com/',
    name: 'Kazu Co. Ltd',
    description:
        "TechnoSofts proudly developed and designed the Kazu Co. Ltd website, a platform dedicated to simplifying the search for cars, trucks, and automotive parts. With intuitive navigation and advanced filters, users can easily browse new and used vehicles or specific parts. The responsive design ensures seamless functionality across all devices, while its engaging layout reflects Kazu Co. Ltd commitment to quality automotive solutions.",
  ),
  PortfolioInfo(
    titleHeading: 'Auto Websites:',
    position: 'https://mtautosservice.com/',
    name: 'MT Auto Service',
    description:
        "MT Auto Services was incorporated by our experts. They specialize in all aspects of the automotive industry including car sales/purchases, appraisals, and technical/servicing advice. Contact them through their website for any assistance. TechnoSofts made sure to provide a responsive and user-friendly interference with secure hosting.",
  ),
  PortfolioInfo(
    titleHeading: 'Press Release Distribution:',
    position: 'https://kingnewswire.com/',
    name: 'KingNews Wire',
    description:
        "We crafted King Newswire that provides gateway to high-quality press release distribution services designed to elevate brands through immediate submission to major news sites. TechnoSofts created this website with the top-quality and user-friendly interference according to our client’s need.",
  ),
  PortfolioInfo(
    titleHeading: 'Press Release Distribution:',
    position: 'https://publicshade.com/',
    name: 'Public Shade',
    description:
        "Public Shade, a versatile blog platform for sharing engaging content across various topics. From lifestyle tips to travel stories and industry news, it offers a dynamic space for readers and writers. With a clean, responsive design and enhanced navigation, the website ensures an exceptional user experience across devices. Public Shade reflects TechnoSofts' commitment to creating professional, user-friendly digital platforms for content creators.",
  ),
  PortfolioInfo(
    titleHeading: 'Press Release Distribution:',
    position: 'https://technotrendings.com/',
    name: 'Techno Trendings',
    description:
        "TechnoSofts proudly designed and developed TechnoTrendings, a dynamic blog and news platform that delivers the latest updates on technology, business, innovation, and more. The website offers a clean, modern layout, making it easy for readers to explore trending topics and insightful articles. Built with a responsive and user-centric design, TechnoTrendings ensures seamless browsing across all devices. By incorporating advanced SEO techniques and structured content, TechnoSofts has enhanced the platform’s visibility, creating a valuable resource for tech enthusiasts and professionals alike.",
  ),
  PortfolioInfo(
    titleHeading: 'Accounting Software:',
    position: 'https://technosofts.umarsaith.com/login',
    name: 'TechnoSofts Accounting Software',
    description:
        "Our expertise also crafted TechnoSofts Accounting Software that is designed to streamline accounting processes, empower businesses of all sizes, and provide real-time insights for informed decision-making. Explore how it can transform your accounting processes and unlock new possibilities for your business today.",
  ),

  // PortfolioInfo(
  //   position: 'https://funswingsports.com/',
  //   name: 'Fun Swing Sports',
  //   description:
  //       "We designed and developed a website for export of Sportswears, Martial arts, Cycling wears and Paintball suits throughout the globe. In the website visitors can order online a specific product/s via an inquiry form to the site admin. Website is developed in WordPress WooCommerce platform with responsively and eye-catchy design.",
  // ),
  // PortfolioInfo(
  //   position: 'https://scooperaindustry.com/',
  //   name: 'Scoopera Industry',
  //   description:
  //       "We designed and developed a website for a Pakistani client. Using this website visitors can order online Sportswear uniform, Fitness wear, Jackets and Martial arts wearthroughout the globe. Website is developed responsively and awsome design.",
  // ),
  // PortfolioInfo(
  //   position: 'https://pakmedsurgical.com/',
  //   name: 'Pak Med Surgical',
  //   description:
  //       "We designed and developed a website for a Pakistani client. Using this website people can order online all sorts of surgical and beauty Instruments any time at any place.",
  // ),
  // // PortfolioInfo(
  // //   position: 'https://taxfellow.co.uk/',
  // //   name: 'TaxFellow',
  // //   description: "",
  // // ),
  // // PortfolioInfo(
  // //   position: 'https://kingnewswire.com/',
  // //   name: 'KingNews Wire',
  // //   description: "We crafted King Newswire that provides gateway to high-quality press release distribution services designed to elevate brands through immediate submission to major news sites. TechnoSofts created this website with the top-quality and user-friendly interference according to our client’s need.",
  // // ),
  // PortfolioInfo(
  //   position: 'https://twenty1degree.com/',
  //   name: 'Twenty1degree',
  //   description:
  //       "Twenty1degree Sports is a website that contains all sorts of sports wear, casual wear and Fitness wear for men & women. You can send your query through the website along with your requirements and then they will contact you.",
  // ),
  // // PortfolioInfo(
  // //   position: 'https://mangaint.com/',
  // //   name: 'Manga International',
  // //   description:
  // //       "Manga International is a website that contains all sorts of sports wear, casual wear and Fitness wear for men & women. You can send your query through the website along with your requirements and then they will contact you.",
  // // ),
  // PortfolioInfo(
  //   position: 'https://fitnessfirst.pk/',
  //   name: 'Fitness first',
  //   description:
  //       "We developed an e-commerce store for Fitness fiest - a Playground Facilities Provider based in sialkot. A responsive website with complete description of product. User can add to cart the product easily and place order with cash on delivery.",
  // ),

  // PortfolioInfo(
  //   position: 'https://fanstar.pk/',
  //   name: 'FanStar',
  //   description:
  //       "TechnoSofts proudly announces the successful completion of our Project named “FanStar” for our valuable client Mr. Jawad from Gujranwala. Since 1987, U.I. Industries have steadily progressed by inculcating high cultural values combined with vision passion, and continuous hard work to pave their way into the fans manufacturing industry.",
  // ),
  // PortfolioInfo(
  //   position: 'https://rizbash.com/',
  //   name: 'Rizbash',
  //   description:
  //       "TechnoSofts is happy to announce another achievement of successful completion of another project named “Rizbash” for our valued client Mr. Imran Ghani from Sialkot. Rizbash is a website, with women's fashion products and babar tools and their specialization is false eyelashes for women.",
  // ),

  // // PortfolioInfo(
  // //   position: 'https://www.rentz.pk',
  // //   name: 'Rentz.pk',
  // //   description:
  // //       "We designed and developed a website for a rental management company based in Pakistan. Rentz.pk is a full-service Rental Management Company, providing efficient and economical services to its clients in Pakistan.",
  // // ),
  // // PortfolioInfo(
  // //   position: 'https://www.bazaarpak.com/',
  // //   name: 'Bazaar Pak',
  // //   description:
  // //       "We designed and developed an e-commerce store that contains all sorts of products like grocery, health products, beauty and cosmetics, electronics products, etc. you can order them online and you can also track your order through this website/store.",
  // // ),
  // PortfolioInfo(
  //   position: 'https://plaiceshadeleather.com',
  //   name: 'Plaice Shade Leather',
  //   description:
  //       "We designed a website for Plaice Leather Industries. Plaice Shade Leather is basically a website for making custom leather jackets. Their goal is d to make Custom Leather Jackets that inspire individuality affordable by cutting out the middlemen and giving the well-deserved share to the craftsman directly while benefiting the consumer as well.",
  // ),
  // // PortfolioInfo(
  // //   position: 'https://alle.pt/',
  // //   name: 'Alle.pt',
  // //   description:
  // //       "Alle.pt is basically an e-commerce website like eBay/Amazon, we also made their website for the whole sellers, and Retailers based. We build an application for them containing a chatbox module and tracking module.",
  // // ),

  // PortfolioInfo(
  //   position: 'https://www.tailortag.com/',
  //   name: 'Tailor Tag',
  //   description:
  //       "We developed and designed an online e-commerce website for tailor tags. You can order all kinds of t-shirts, dress shirts for men, etc. online from this website. TAILORTAG is a smart formal fashion retail brand for MEN. It has brought an international edge to the collection of men's style and insight into global fashion trends, it appeals to the men on the go-to with a sense of style who appreciates value without compromising quality.",
  // ),
  // // PortfolioInfo(
  // //   position: 'https://bassoninstruments.com/',
  // //   name: 'Basson Instruments',
  // //   description:
  // //       "We developed and designed an inquiry based website for Basson instruments. They manufacture and supply a comprehensive range of nail, skin, and hair care implements. They also provide custom designs and OEM productions. All you have to do is to send your inquiry and they will get back to you.",
  // // ),
  // // PortfolioInfo(
  // //   position: 'https://firstbahawalpurfabrics.com/',
  // //   name: 'First Bahawalpur Fabrics',
  // //   description:
  // //       "We developed and designed a website for the first Bahawalpur fabrics. They manufacture all kinds of products including sportswear, casual wear and accessories etc. You get all product details from their website",
  // // ),
  // // PortfolioInfo(
  // //   position: 'https://texpoent.com/',
  // //   name: 'TexpoEnt',
  // //   description:
  // //       "We developed an online inquiry-based website for TexpoEnt. They have all sorts of sportswear products, boxing equipment, gloves, hockey, Material and gears, street and casual wear clothing,etc. You can send them inquiry and order your favorite product.",
  // // ),
  // PortfolioInfo(
  //   position: 'https://mismaeelbrothers.com',
  //   name: 'M Ismaeel Brothers',
  //   description:
  //       "We have designed and developed an online website for Ismael Brothers. They manufacture Dental and surgical instruments. You can contact them for more details and order the product",
  // ),

  // //Data 1
  // //Data 1
  // // PortfolioInfo(
  // //   position: 'https://bassoninstruments.com/',
  // //   name: 'Basson Beauty Instruments',
  // //   iconImage: 'assets/beason.jpg',
  // //   description: "Basson Beauty Instruments is a leading manufacturer and exporter of all kinds of single-use and reusable Beauty Instruments worldwide.",
  // // ),
  // // PortfolioInfo(
  // //   position: 'https://www.bazaarpak.com/',
  // //   name: 'Bazaar Pak',
  // //   iconImage: 'assets/bazzar.jpg',
  // //   description:
  // //       "We designed and developed an e-commerce store that contains all sorts of products like grocery, health products, beauty and cosmetics, electronics products, etc. you can order them online and you can also track your order through this website/store.",
  // // ),
  // // PortfolioInfo(
  // //   position: 'https://www.tailortag.com/',
  // //   name: 'Tailor Tag',
  // //   iconImage: 'assets/tailor.jpg',
  // //   description:
  // //       "We developed and designed an online e-commerce website for tailor tags. You can order all kinds of t-shirts, dress shirts for men, etc. online from this website. TAILORTAG is a smart formal fashion retail brand for MEN. It has brought an international edge to the collection of men's style and insight into global fashion trends, it appeals to the men on the go-to with a sense of style who appreciates value without compromising quality.",
  // // ),

  // PortfolioInfo(
  //   position: 'https://greenridgeknives.com/',
  //   name: 'Green Ridge Knives',
  //   description:
  //       "We designed and developed Green Ridge Knives which provides customers with an impressive array of exclusive weaponry. They are committed to staying at the forefront of innovation. TechnoSofts integrated online booking for user convenience and efficient service management.",
  // ),
  // // PortfolioInfo(
  // //   position: 'https://kingnewswire.com/',
  // //   name: 'King Newswire',
  // //   description:
  // //       "We crafted King Newswire that provides gateway to high-quality press release distribution services designed to elevate brands through immediate submission to major news sites. TechnoSofts created this website with the top-quality and user-friendly interference according to our client’s need.",
  // // ),

  // PortfolioInfo(
  //   position: 'https://repairgenious.com/',
  //   name: 'Repair Genius',
  //   description:
  //       "We crafted a professional website for the Repair Genius. Their services include carpentry, painting, AC repair, plumbing, handyman services, moving, electrical work, AutoCAD drafting and hydraulic system fixing. TechnoSofts ensured smooth transitions and animations to enhance user engagement.",
  // ),
];
