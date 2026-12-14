Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280408;
	b=1q+b1omlaorSw5VaC9eKkH+ndjmP53Ya3Os7yi6bK+ifquSejn+AsnjbDidawaP8RmlZ
	 LiEaEWoeAopWrTBtJnFwr4K0N753BgMdAD9CQvwEOieKOUe7gcjsDoZ5XBfMGv3THwcUO
	 FDCHR1AzqnKS6jVnZAJ9xQyiigwIujDu2zD5Q9FUsagokLjRtiPKdGUN0ZikL+rUhtRoj
	 nAwKN0HIZWgY+rrNIjP2bZnRTXQQ4nwggt9hl3Y5UheMOZ4A7AXhOV6BkW7Eo/5o+oPx8
	 qHe989c60cz5qlJxoUOGUFSdGGUR3pVxzmSviZRz7lwV7pKqIylqYkCj8pGfuVmbNGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
	b=RCJ+2+QgcTa/gDtHj+MdTXe6ofFeaks3aMNl+m1G3yUrqkPCstG1SsjrQtGP8h/mW9ur
	 YNa/5rvXbmunad28PM3q/n7OEMutIIkBh47lXs1fWCymqasmljJS9PnOZaGH5mZe+NlA3
	 HjdBiNdTPNcCwPRLbzR/qaqlQZlDlvtr8o0V6Xtgac2GFR8hF1y+6WsC83cTyys6M+6wV
	 fNHXuvG2gfEly8ga+P+Uqj81BXxQTPAYTwZM2fZ95Ux+GhqmeKLh7pNmqq0XPZD3oo1I7
	 ukLCVhvIhEiFuqiagagj0Fb1f+xgkEd3mE6QBlPme57eBCURDC4S1mC+fibV5iyeXMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA476606A31D
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 20:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA476606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Jf1if79g
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a358881793so12166f8f.0
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 12:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797280406; x=1797885206; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=Jf1if79gYhwFK3P0BBubo2pP6Xfych3iF8PW9hq4mRfym1SLeUQQFU83fmBa46GHUZ
         yCNiCfhgldQwJzZ53pJf/Tbo8TxNFITBD/z7uUGFi6rVhF+3FunzlK3OMZsRxDCoM1Yc
         zdipr9JyQvJNXzQ1VTFP8OHbJ6Q0ID6pm3FFZB9Sit3mW88SMaT/8em/IGif3F2axflx
         6hSG24ay946Xf7LVIRIcfyM4y8tJXLo/rwizUqP7wKumQhy7SrpWKsbE3ha8gIrotmDe
         BCIDw0E6oqn1/ud7FlpktDxc1eN9uuR9gUp1+DTk3eG8InKAfQef/QHfUWy5vetgPp6P
         0rIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797280406; x=1797885206;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mPayMDIsu3jPdfgZum/G9kuIPA8zs8/40ghdw03SGpc=;
        b=NwBMXGpq0kaQkWSSAgpnBtZxXMan5ESejZEV/eom6RGbx3yeD8wfBSOG6GokuOkzKG
         uzV4T+0RS9fPbJaSfQebHkcyZQRsdrldSvMD1zRYJXMjUqyX9ziSt27FxCyMv1dsAzjA
         0Y675cGtuu13MnsUtZ5Iki4CWc5oh+7P4y6dDP7kPJDzGO/n1oftbWgMT28OS5ohsp77
         lVUoxpqrx0/m9c7UnWeTuWAszrHjhSO9vNuxK8wuOzANs31BHWQKhMLl8cI1dhxb3KFj
         tEPedUKXJjNAtrDzdT/vdzPdONDghr0JyxXAHYrqPDWgbhr9KeszcxNxkrh3rL8qdeRQ
         +WbQ==
X-Forwarded-Encrypted: i=1; AL+hErFR3g+D9eGJqzueo/2u6Efc/haEnckn2PJtBvm8Pur0xmAsfTBoILgswjsSk7twmQXWSehPBAw0lhjGGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGs4bpDi/sFHzfHrt7hnLb9omJnuY4WENH19UoOZBA5yL9mKqpY
	q4UgEcUd/JOv+uhliKZCJ6DWsARWJ1OgkndJJNMU4CI9t1pGnFl5F3kIvfT7P+Xh0Xo=
X-Gm-Gg: AZFdTZevoSoTPB8mUh8wpRdkmQeDNM/EI88DdqUmKVt5XoJdBuu3c6s647w3mu5ZmoY
	F/ob0HDBiqXhDkH8lEN30xk2uGBMILU1RH6DYo2DEGi4H3fJgd3SVu/DC7aX26bOWc+4xyrrirT
	vowam94F2fLmWHYAMqI1UKH42aGGiEQyPiBJOk5NrqL4KUDRJ6m6b3kmLflEDdpezDSZYMtbRmL
	cq91HFLgZhubHbZie8j3pwFar5YN0Gtz61zWB5raozl/zswZPMcu8eRioD/Rmrs+gt/kIzxSdoB
	3l35T7zlbZAEOae2SMPg1+KMU//0kymB0+PI+Ls6WejC9tO71r50pms08awxjnBPLzTiFangiVI
	fqXgqmSeif21Hg6aFjbv0Zz31cafh5tKGpEsk9n8y7RdFZpnb3THp8uQRaS28uOdLApdYzgRI2h
	wwKTVPjqfHiJp98VHV3A+RYisyNRyIPw+9LSiCHItIr8VEhqr2l25tEtqNZD2gbW43p/sBB0Vt6
	PY3/mfyArcyXjNuxIvwXm7lfZphEzI9AYYzuKylRpcI/ShC3hv1ov2Qj1+JPqkeZs+4VVUgCmul
	sDSGyo3iEs8mfeUZrYwRLMawuvzhHp1A1sYdbaVWZJnYYjF34B7YEn8=
X-Received: by 2002:a5d:5d04:0:b0:4ae:c8ff:2302 with SMTP id ffacd0b85a97d-4e4e62ee3d3mr14340965f8f.49.1797280405993;
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90478808esm235895f8f.45.2026.12.14.12.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:33:25 -0800 (PST)
Date: Mon, 14 Dec 2026 21:33:23 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: venkat.yadlapati@yahoo.com
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Badhri Jagan Sridharan <badhri@google.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, Liam Girdwood <lgirdwood@gmail.com>, 
	Mark Brown <broonie@kernel.org>, linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-usb@vger.kernel.org, mfd@lists.linux.dev, 
	linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
Message-ID: <ayBSESG6r7Yk4n3y@monoceros>
References: <20261213-aries-mt6375-v2-0-622da5156ad6@yahoo.com>
 <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="vvgclze7rhwsdya7"
Content-Disposition: inline
In-Reply-To: <20261213-aries-mt6375-v2-5-622da5156ad6@yahoo.com>


--vvgclze7rhwsdya7
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v2 05/12] mfd: mt6375: Add MediaTek MT6375 SubPMIC
MIME-Version: 1.0

Hello,

On Sun, Dec 13, 2026 at 10:20:56PM +0530, Venkat Yadlapati via B4 Relay wrote:
> +#include <linux/array_size.h>
> +#include <linux/bitfield.h>
> +#include <linux/bits.h>
> +#include <linux/dev_printk.h>
> +#include <linux/device.h>
> +#include <linux/err.h>
> +#include <linux/i2c.h>
> +#include <linux/interrupt.h>
> +#include <linux/mfd/core.h>
> +#include <linux/mod_devicetable.h>

Please don't' include <linux/mod_devicetable.h>. of_device_id is already
defined via <linux/i2c.h> and <linux/mod_devicetable.h> pulls in several
more *_device_id that you don't use and that thus create unneeded build
dependencies.

Same for patch 6 (with <linux/platform_device.h> instead of <linux/i2c.h>).

Best regards
Uwe

--vvgclze7rhwsdya7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsgUpAACgkQj4D7WH0S
/k7/mAf/UmEYa9vNIk8qJ8D7gnmxxO8CA+7bIfXVMtqcbCtwZRp5LFYTRNtv52yr
UL54y7aDeU66D0r1TbHDLNUQiQGIVaNI/njCqH1/zQLAWbwfATFHGZp4khl/773C
Xtd/S0zsiua/EdeqA8b2fb1gxF+kfa3hM3W84l/zFIsbS7p6nG/4nHizZVT92PuP
ZnaJkMxnjaYBZhsgdnKbpeO/2VVa5AVjSHvEZWHsAhntejD8Z5yIgS8e5NnW/7rD
FdYBFpMMFXrIl1igena+/2Fw88dTMVrt1weYsIpAQhw/awpNeFdzYEuiUdZ/Xydh
CBxLI8lOh4bVo7rs13swO6iVZXme/g==
=UJ5+
-----END PGP SIGNATURE-----

--vvgclze7rhwsdya7--
