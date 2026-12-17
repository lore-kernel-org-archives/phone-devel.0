Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466795;
	b=0N7fXxYs94ZzS5xGGIvIbKkSHvsG5M7MeKB6vE0twec1QV9X+pI8NEEuwGNacQ4IoPt/
	 jLwaPh747qKnR1lUQKrMorc9dq9NP/uL8HJIWiY6F4YSh8lIJwdCnsE/hQGav+3mjjGxA
	 E+6lKdMGYG9zTXxTyl76WIuQko/2DSKSq9e0UDrExSBWiEKw9tphBJspLHOksAr5mYWJC
	 f+DPxmFFOLqx1DR7JRBwFRWZz1O0BOsSukuMbT7j+2pKvT3aA4j/2mX61tMIW69wQoPSB
	 Bzvx+0VyP5gDmzXci5tHloqwOEQJ5jnzj3lWFcmyDo294BsBe09gneutwADBRhyPjGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
	b=KeBWIqf5HFxwvasHBgERP3nwWIETgLD2QFEsvsJ7cNgbt+8oD0BQT9FM8ZuxCTFnamsz
	 0Flu+3BroE7fJ7qRwzfKZU1TEUV7wvnxEZIZ36HUmDwdywBnvNf8R9td7DSKy1p7+FHdA
	 tp5mzyUqMf2T9PDMbGqkKUp9irpC/xqrWch7KkRzHuZKLE5dR8MRaRtln5Hp0/w3PNEi/
	 nGKRtKxgLbGmE6oVyr70idNJfVBD9IEPxN9OTbFoF9sjoEsvC6V7sTFFk8cff623/tWhB
	 S5qNqSf3JDZ+4KUyJdXZNodx0OvP5S1twStMYIxYxE1rjDDXqNzCKTQdNKgDxv0MKOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5w1mabA;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FA3606A320
	for <phone-devel@vger.kernel.org>; Thu, 17 Dec 2026 00:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FA3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F5w1mabA
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso97487f8f.0
        for <phone-devel@vger.kernel.org>; Wed, 16 Dec 2026 16:19:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797466793; x=1798071593; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=F5w1mabAzd2rFcBMHwDCvsTqIOZKgtip6hqqh3njmFrhluDShk9IydcoOgtmLBsfzp
         dIUilpbqC0f3EMuWy2WPu0mdo1VKQ46vliPZyenFrGov1dfGqTGAjCP4ic1bB8dHP7yV
         UV5+MEMvbwDxrezNoI3V+4njFCiIrKmtFDNOUrft1kSwUiP6liPtdDYcULScrAd4MhGC
         ithYMMxUBR0r/NuI9lXCZ45eSolxnt0MCAVxoz6nYC2K1MrMrFxdr/KzVrP6KQGk+jJ1
         7GWIosvMx8dKbQJHdoQJkVAIa2LiJYsS73TnO/eL9MKGfzqOFxq5dPpefET0HLFAespg
         O0IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466793; x=1798071593;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vg9FnoFw0cztYaI8+xwoxWAsyGrR73hDMz9ayzF8w9k=;
        b=rEfCApljCFszdVbJTK3NVkL9VHhKAtjocav59LgafheogkXIduxAVESs4QRmwwceqZ
         pV0ZDSk9Q4E5kK5dPWwFBBG2w93viBEkhklcxRA2EtgLpikrDu8iEIijiSfXieEHagdi
         DGh4QHhXXMz9sMDSzo94feZl0ZaBbSSySRV2TpB7bn0tRqy09q4mWmypARvuiCq+7qYQ
         WiCapvAFBv6NFDE0Xq33nERW73ShwyDoVo7T+vczRlx/bwzoOW9cmr/6/JFzjmZqB8xP
         LR9r/nRItIwwi7aHQ4l/QZaV7zHLDWm8HdYlricNvQUvQFYjOkXuPFQJUtzjgZ56GTE8
         OVjQ==
X-Forwarded-Encrypted: i=1; AL+hErEvQBgjOJJbAGvQw8FGYWbpSyGobCvv1rRN7gOCE73/DWWZk5sW18FrFbp5QdwwxDNqfPo1Vbp1T5cJcA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEo5uYD+I06DKidskAn7wbx0JNvgU4PJyU/M7EPsm2aPQpK5J3K
	ndAbeVs2qJwKlNL8FavlCPn6o3j6oMDwMd6waGsAU5NfbUaayaJyul85
X-Gm-Gg: AZFdTZca9zhWSMOw761gWG4TXIJZSKZstls0jlnsbmtYo8ZMvaLD2vcGp2y8j5S4uy+
	EQ2y0tFBqps+yuTMfFbIVs9EmiHqvzZajjH0j21+ybCRwY3pUAtA2saMgegvUw1OnbqmMXUtR3i
	wqrcDsJDV51/EH2dVRbE1xElnVBUPilmEwUW2XE228LLWoigrhoFcyqs6PrqwXXTEqp+tEjvk4u
	uaaykm5fZiGRhcsGfOS9zd4aFOKr2BUMNZW9z/nxTNj0Xb6qBf5FxILIKndFVB9nl3qkAjNRrAw
	jb4h5+qo9rsPQKSByE/o7q51bVDdVlNClhAU9CplkjN0BccYqJI8JG+8VlQo04joFgt5y9vJXRD
	xgetxo+ckcFMf0aTw46ai4WmXBSDMscCUa2QiWAvr1X73y7qYc1mTJ/dEbUMqwRFPkDbqLAYut0
	mtG8DyP9hwt80tFphe0erlV2jAu4VjnW1eABjc2zhTqH+5VILlrYu7dNVj7FVILxld8OhEUFWjR
	RRojyY2GISBFYrwyAASR4vYH43zBqaGtwbWIl4igZgbC2yYZemUqRfNzs7vP/ydAesFihiJBz18
	T4e+G8w6U2WNn5XSvDoGzbp4TRciKPhhD0sxtWxG1I+oQeB4V5O2eZRT9ZBVIQeSWpelLdtiPPq
	66BYwJBjb1YpYLJ2o01h+eMgVQvnkB0EovMLWG8CuwtAwshp75A==
X-Received: by 2002:a05:6000:22ca:b0:4d7:a608:379e with SMTP id ffacd0b85a97d-4ec1ebe0914mr191359f8f.25.1797466793042;
        Wed, 16 Dec 2026 16:19:53 -0800 (PST)
Received: from [192.168.0.10] (catv-78-139-0-46.catv.fixed.one.hu. [78.139.0.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm10116178f8f.14.2026.12.16.16.19.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 16:19:52 -0800 (PST)
Message-ID: <0dd77aad62380f13239d4fd8b0b09d0d588c2187.camel@gmail.com>
Subject: Re: [PATCH v4] dt-bindings: usb: samsung,exynos-dwc3: Add
 Exynos7885 support
From: David Virag <virag.david003@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Rob Herring	
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley	
 <conor+dt@kernel.org>, Peter Griffin <peter.griffin@linaro.org>, Alim
 Akhtar	 <alim.akhtar@samsung.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, Umer Uddin
	 <umer.uddin@mentallysanemainliners.org>, linux-usb@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	phone-devel@vger.kernel.org
Date: Thu, 17 Dec 2026 01:19:51 +0100
In-Reply-To: <20261217000926.2255516-1-virag.david003@gmail.com>
References: <20261217000926.2255516-1-virag.david003@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-17 at 01:09 +0100, David Virag wrote:
> Exynos7885 SoC has a DWC3 compatible USB controller, so it can reuse
> the
> existing Exynos glue layer. It is also compatible with the Exynos850
> variant. Document Exynos7885 compatible.
>=20
> Signed-off-by: David Virag <virag.david003@gmail.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
> ---
> This patch is split from a set consisting of DWC3, PHY, and DT
> patches
> to support USB on the Exynos7885 SoC [1].
>=20
> [1]
> https://lore.kernel.org/linux-samsung-soc/20261125145458.2594179-1-virag.=
david003@gmail.com/T/
>=20
> Changes in v2:
> =C2=A0- Use samsung,exynos850-dwusb3 fallback compatible
>=20
> Changes in v3:
> =C2=A0- Use an enum with the exynos990 entry to keep the exynos850-
> compatible
> =C2=A0=C2=A0 entries together and keep code clean.
>=20
> Changes in v4:
> =C2=A0- Split DWC3 patch out of the set
> =C2=A0- Add Reviewed-by tag
>=20
> =C2=A0Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml | 3
> +++
> =C2=A01 file changed, 3 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml b/Documentation/devicetree/bindings/usb/samsung,exynos-
> dwc3.yaml
> index 8af0143c3e47..f62e3ed82257 100644
> --- a/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> +++ b/Documentation/devicetree/bindings/usb/samsung,exynos-dwc3.yaml
> @@ -24,6 +24,9 @@ properties:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos8890-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos7-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos7885-dwusb3
> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: samsung,=
exynos850-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - items:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos990-dwusb3
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 - const: sam=
sung,exynos850-dwusb3

I seem to have accidentally sent an older version of the patch with the
new commit message/changelog. Apologies for the noise, I am sending v5
to fix it!
