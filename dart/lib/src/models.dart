/// Response models for the Metadata Extractor API.

/// API Response wrapper.
class MetadataextractorResponse {
  final String status;
  final dynamic error;
  final MetadataextractorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  MetadataextractorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory MetadataextractorResponse.fromJson(Map<String, dynamic> json) => MetadataextractorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? MetadataextractorData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Metadata Extractor API.

class MetadataextractorData {
  String? requestUrl;
  String? url;
  String? canonical;
  String? lang;
  String? charset;
  String? title;
  String? image;
  List<MetadataextractorDataFaviconsItem>? favicons;
  String? author;
  String? description;
  String? keywords;
  String? source;
  String? price;
  String? priceCurrency;
  String? availability;
  String? robots;
  List<dynamic>? jsonld;
  String? ogUrl;
  String? ogLocale;
  String? ogLocaleAlternate;
  String? ogTitle;
  String? ogType;
  String? ogDescription;
  String? ogDeterminer;
  String? ogSiteName;
  String? ogImage;
  String? ogImageSecureUrl;
  String? ogImageType;
  String? ogImageWidth;
  String? ogImageHeight;
  String? twitterTitle;
  String? twitterDescription;
  String? twitterImage;
  String? twitterImageAlt;
  String? twitterCard;
  String? twitterSite;
  String? twitterSiteId;
  String? twitterUrl;
  String? twitterAccountId;
  String? twitterCreator;
  String? twitterCreatorId;
  String? twitterPlayer;
  String? twitterPlayerWidth;
  String? twitterPlayerHeight;
  String? twitterPlayerStream;
  String? twitterAppNameIphone;
  String? twitterAppIdIphone;
  String? twitterAppUrlIphone;
  String? twitterAppNameIpad;
  String? twitterAppIdIpad;
  String? twitterAppUrlIpad;
  String? twitterAppNameGoogleplay;
  String? twitterAppIdGoogleplay;
  String? twitterAppUrlGoogleplay;
  List<MetadataextractorDataHeadingsItem>? headings;
  List<MetadataextractorDataImgtagsItem>? imgTags;
  String? responseBody;
  String? viewport;
  String? themeColor;
  String? applicationName;
  String? ogImageAlt;

  MetadataextractorData({
    this.requestUrl,
    this.url,
    this.canonical,
    this.lang,
    this.charset,
    this.title,
    this.image,
    this.favicons,
    this.author,
    this.description,
    this.keywords,
    this.source,
    this.price,
    this.priceCurrency,
    this.availability,
    this.robots,
    this.jsonld,
    this.ogUrl,
    this.ogLocale,
    this.ogLocaleAlternate,
    this.ogTitle,
    this.ogType,
    this.ogDescription,
    this.ogDeterminer,
    this.ogSiteName,
    this.ogImage,
    this.ogImageSecureUrl,
    this.ogImageType,
    this.ogImageWidth,
    this.ogImageHeight,
    this.twitterTitle,
    this.twitterDescription,
    this.twitterImage,
    this.twitterImageAlt,
    this.twitterCard,
    this.twitterSite,
    this.twitterSiteId,
    this.twitterUrl,
    this.twitterAccountId,
    this.twitterCreator,
    this.twitterCreatorId,
    this.twitterPlayer,
    this.twitterPlayerWidth,
    this.twitterPlayerHeight,
    this.twitterPlayerStream,
    this.twitterAppNameIphone,
    this.twitterAppIdIphone,
    this.twitterAppUrlIphone,
    this.twitterAppNameIpad,
    this.twitterAppIdIpad,
    this.twitterAppUrlIpad,
    this.twitterAppNameGoogleplay,
    this.twitterAppIdGoogleplay,
    this.twitterAppUrlGoogleplay,
    this.headings,
    this.imgTags,
    this.responseBody,
    this.viewport,
    this.themeColor,
    this.applicationName,
    this.ogImageAlt,
  });

  factory MetadataextractorData.fromJson(Map<String, dynamic> json) => MetadataextractorData(
      requestUrl: json['requestUrl'],
      url: json['url'],
      canonical: json['canonical'],
      lang: json['lang'],
      charset: json['charset'],
      title: json['title'],
      image: json['image'],
      favicons: (json['favicons'] as List?)?.map((e) => MetadataextractorDataFaviconsItem.fromJson(e)).toList(),
      author: json['author'],
      description: json['description'],
      keywords: json['keywords'],
      source: json['source'],
      price: json['price'],
      priceCurrency: json['priceCurrency'],
      availability: json['availability'],
      robots: json['robots'],
      jsonld: (json['jsonld'] as List?)?.cast<dynamic>(),
      ogUrl: json['og:url'],
      ogLocale: json['og:locale'],
      ogLocaleAlternate: json['og:locale:alternate'],
      ogTitle: json['og:title'],
      ogType: json['og:type'],
      ogDescription: json['og:description'],
      ogDeterminer: json['og:determiner'],
      ogSiteName: json['og:site_name'],
      ogImage: json['og:image'],
      ogImageSecureUrl: json['og:image:secure_url'],
      ogImageType: json['og:image:type'],
      ogImageWidth: json['og:image:width'],
      ogImageHeight: json['og:image:height'],
      twitterTitle: json['twitter:title'],
      twitterDescription: json['twitter:description'],
      twitterImage: json['twitter:image'],
      twitterImageAlt: json['twitter:image:alt'],
      twitterCard: json['twitter:card'],
      twitterSite: json['twitter:site'],
      twitterSiteId: json['twitter:site:id'],
      twitterUrl: json['twitter:url'],
      twitterAccountId: json['twitter:account_id'],
      twitterCreator: json['twitter:creator'],
      twitterCreatorId: json['twitter:creator:id'],
      twitterPlayer: json['twitter:player'],
      twitterPlayerWidth: json['twitter:player:width'],
      twitterPlayerHeight: json['twitter:player:height'],
      twitterPlayerStream: json['twitter:player:stream'],
      twitterAppNameIphone: json['twitter:app:name:iphone'],
      twitterAppIdIphone: json['twitter:app:id:iphone'],
      twitterAppUrlIphone: json['twitter:app:url:iphone'],
      twitterAppNameIpad: json['twitter:app:name:ipad'],
      twitterAppIdIpad: json['twitter:app:id:ipad'],
      twitterAppUrlIpad: json['twitter:app:url:ipad'],
      twitterAppNameGoogleplay: json['twitter:app:name:googleplay'],
      twitterAppIdGoogleplay: json['twitter:app:id:googleplay'],
      twitterAppUrlGoogleplay: json['twitter:app:url:googleplay'],
      headings: (json['headings'] as List?)?.map((e) => MetadataextractorDataHeadingsItem.fromJson(e)).toList(),
      imgTags: (json['imgTags'] as List?)?.map((e) => MetadataextractorDataImgtagsItem.fromJson(e)).toList(),
      responseBody: json['responseBody'],
      viewport: json['viewport'],
      themeColor: json['theme-color'],
      applicationName: json['application-name'],
      ogImageAlt: json['og:image:alt'],
    );
}

class MetadataextractorDataFaviconsItem {
  String? rel;
  String? href;
  String? sizes;

  MetadataextractorDataFaviconsItem({
    this.rel,
    this.href,
    this.sizes,
  });

  factory MetadataextractorDataFaviconsItem.fromJson(Map<String, dynamic> json) => MetadataextractorDataFaviconsItem(
      rel: json['rel'],
      href: json['href'],
      sizes: json['sizes'],
    );
}

class MetadataextractorDataHeadingsItem {
  String? level;
  String? text;

  MetadataextractorDataHeadingsItem({
    this.level,
    this.text,
  });

  factory MetadataextractorDataHeadingsItem.fromJson(Map<String, dynamic> json) => MetadataextractorDataHeadingsItem(
      level: json['level'],
      text: json['text'],
    );
}

class MetadataextractorDataImgtagsItem {
  String? src;
  String? alt;
  String? width;
  String? height;

  MetadataextractorDataImgtagsItem({
    this.src,
    this.alt,
    this.width,
    this.height,
  });

  factory MetadataextractorDataImgtagsItem.fromJson(Map<String, dynamic> json) => MetadataextractorDataImgtagsItem(
      src: json['src'],
      alt: json['alt'],
      width: json['width'],
      height: json['height'],
    );
}

class MetadataextractorRequest {
  String url;

  MetadataextractorRequest({
    required this.url,
  });

  Map<String, dynamic> toJson() => {
      'url': url,
    };
}
