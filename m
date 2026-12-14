Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236448;
	b=rMwQ8XNcak4eDK5EkavFJPtzoeYEh8NtoHo2uyHs1EFZQ3knbK77bAEGxnIlEtLqXtnZ
	 xnlrnyUCMJeonF7oBnsq8MoG2tV0GWhjcSHzdfv5982JJmnW8mJmy167DpqoSPxke1EK/
	 NLDsK4Si8powydVLh6iDLsUCKxwdN8Fd2so6mJbJoMgWYNaYceOqZ1+anErXiUkKMrh95
	 F74PZqf5dX9kzbsLS+U7i+uvC0gjuAvLBNA2q/XhFz9DWafs8G6T4OLphwmXbmOpyzXJ9
	 vBdqckarcmCisGPpKUMC6luR+D/fW8YRSpD8OwOoJmI+6ZlEGHI/RJ4xfNPkFmlI0uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
	b=n/MHRA7BYIlWyao5O+kE4jZ9+LnXVZtfG0eouTxjXlpFhfwY7+TCwOFKzEMCBp2IBOOG
	 voGtFKWeirw/rotPVJiZHfrRlA+xW0WAfVxr5Yyfu1Th+wuWwf4wQFoSt5JTH2wVyfYeb
	 J/+m6CK5uebmgbPtOw2Vygm4hIC1C22nQRXjzJSOih7kAq651t9dLIkaiakyboC0nVwTg
	 lzINEk4scrlzSSBlQz6BN42nmSWVp7GYNQyW6L2Op4fwzjQgttTu3+U4ZZ7hPMW6TJpjJ
	 +PQ/4c5qjI5cpZliPad3U+FEGb6BOji02jBnFl8zz1HZ6JT7MIILhQK236C2ro4B9YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kNsfNiUs;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FFF606A334
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 08:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74FFF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kNsfNiUs
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2081503f8f.3
        for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 00:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236447; x=1797841247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
        b=kNsfNiUsMB8ZxeCF+hNaR0BaSHTWCmC0Ps7Gp/HEIlul+8J3SZkYQtOfcXak1HPPZN
         FqDtmR2/+Pl7iTdwDabX0lnGXjI8WizYJWKyMhZfMmgtDB2YL9FcEm3/ONtke1po1prj
         k4DBuwEjP5MtFHMERy33yyBPFzhkfKQ/awZQBulTl8c6NI4451ctFLkg1swsuANb0Mnt
         Tm7eoMfzUNR4ZmRcPGw3jjJv3eXzogwNGq9kQohROnWcrGuaeBrQlCBo/QqNO17EyTMW
         0ArDzr1bcALAZbPjWFprhpQUkkXZEujT69Z87cy3+w2yRFItFMKPEkS9/OVgILl5kxQQ
         9tnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236447; x=1797841247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
        b=mUjVPEdLd0nQd0p5Fx2uvY4rzlyV82vuOy5o6EWjHxkSvRSbkEq8GdAMm14VCACH2Q
         HHTAyG+MdSpV+8rh5pk5tZEalBt5hyBqCEdS+JiRpnuc6HiyCfBLrTbDfUu9saNB4Csx
         DFsKKdXhaR3bF5M/4ysGbRW8Xk71VOVTVKWykTWxvm1Hzuzagol0LHjjJOMEowWoPXNM
         KQblZKtaHKrhb+1kxtEKzBKGDWgMl7eXQq43FtQZC/m7jMDS6jNCfKw2sK6kPH8lj1iu
         8y8EB0HdIv/QKkzBJEWOjqEPnNvNfcTZ+84TCmiD2E/vY7pw1L84xES+G+XrsVn1ko5t
         cS3A==
X-Forwarded-Encrypted: i=1; AL+hErEVzgHOes49hzkgNPiPnCi2bx2IuAaoZHEOVJ/lkXUi8c67i76zds/ZhdAwvvEyyoyLO5TfHD+TS8qREg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHW8OhTkq63fqWhkgCLrcdWRMHAJceGdf7Y1uTMzhAmHjqQmFC6
	vuG/6BAJaKEl3m5BO479+0JDeNQ6bihZhknzEBsNm6a5WmM9ZhBib/m2m6MCNOQyQN4=
X-Gm-Gg: AZFdTZcMJ0wbtK9zQW/mllFpvFFnBqZVOUyKEwt/fZcKLUoS/CthqT6VZSY8OiHx0CP
	NyYbZpK6nHSBfs7bSYw23u5viY+2gEGc4lImiXCEFA+bygIEwO91niSwSbZC/dV7gCvcdQrGKiu
	d8wQ8FVh4tdl9cvfz3v6h0ngNSzp4+GkyLe5L7Cv3AtKOi8TEtoV3PDtUACKXuNAQYtUIIJEJVd
	AnFM0bT0rfK2Ne63ClHmkHQOEFeVm6qlb2orvrwwnToz3E9kAE2a+OIfBfk518nQgHBz0+FJiEJ
	mOmbIytZ8Clg0ZHEE/T5L07rW29owGKdgmY4f10GYmUDAmlKASYOGtVIaLH6hNwZdIUC2pgpIUo
	320UJAlyEaPO8/dqqL4JsTIcD0JT/CmyX/HAFJderu00n+HCDLAs4hGVFkj5kj/zUZIGkFd7PFG
	da9mClopb9yC28M9rkjIFG8l5cWw3oDQu3jw/3i9M+PdI2AzDZviiP5xXU+T6pYo5Mp321ye7e6
	FlqCIYgO51XFhxG+wAuQMTOu179M3UcHWhbLuCjOG39PEiK/PsoaRrf5LLDGCdQ+qROZBojnDJj
	1Mi9qQKTWPCyHHis4LvMFKfpQgrgFZFkhXv4q33PlokfbPCf88izR72yh8i/Ij45o29tF/pm1Vo
	FAk3sj0jb0KVob3wly6WjoutzCvE/7BphF03H7u21aa/Lgk5iRh8EkCt5nms=
X-Received: by 2002:a5d:5f06:0:b0:4af:cd40:6fcb with SMTP id ffacd0b85a97d-4e55b16f68fmr8661982f8f.57.1797236446801;
        Mon, 14 Dec 2026 00:20:46 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209b4asm8561428f8f.16.2026.12.14.00.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:46 -0800 (PST)
Date: Mon, 14 Dec 2026 09:20:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Vasiliy Doylov <neko@altlinux.org>
Cc: Frieder Hannenheim <git@fhannenheim.net>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	David Heidelberg <david@ixit.cz>, David Sultaniiazov <x1z53@altlinux.org>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht, 
	Vasiliy Doylov <nekocwd@mainlining.org>
Subject: Re: [PATCH 2/2] media: i2c: Add driver for LC89821x VCM
Message-ID: <ax-mKmMKs_F8lZta@monoceros>
References: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
 <20261212-lc89821x-v1-2-6cf5f1e1f5e0@altlinux.org>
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
	protocol="application/pgp-signature"; boundary="5we7yi4sjrzy2e2d"
Content-Disposition: inline
In-Reply-To: <20261212-lc89821x-v1-2-6cf5f1e1f5e0@altlinux.org>


--5we7yi4sjrzy2e2d
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] media: i2c: Add driver for LC89821x VCM
MIME-Version: 1.0

On Sat, Dec 12, 2026 at 11:04:07PM +0300, Vasiliy Doylov wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>, <linux/i2c.h> already
gives you the *_device_id you need, so just drop
<linux/mod_devicetable.h>. (<linux/mod_devicetable.h> pulls in several
unneeded definitions and so increases the amount of build depdendencies
for your driver without benefit. As there is no good use of that header,
I'm working on removing it.)

Best regards
Uwe

--5we7yi4sjrzy2e2d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfptkACgkQj4D7WH0S
/k6INwf/dB0znEmSFc7IdIctQCafgGZZOtTndj5vZzigoIgRcMAiAq/ioakko8pj
uKDE/LAIdlgeNP8gU8IL+iQhm9EtVBclAPUmMdi39sWZ8HhBgi0/q0q2ug2Z82P0
Z/2sYUC4WfYP930mL4LdjcLEDyMQfJQZCsEJGdtyFLqSVdxtZ5/PVNUPF+uC2QTe
XKdfVufYoeeheyaRmG4UyX6NpweYfK2tV0gh4SWFoyGIFnl4vr8vKXshRCCwPGo5
qTZFcxzf0v8/fv3gynFz4fU0QlDHQohW4KhFSxwTrfsglNFV609VQkrNxmb+hSbH
d0XXBuqXAZZ5BQo0SFH34csjuQQzNg==
=rZdv
-----END PGP SIGNATURE-----

--5we7yi4sjrzy2e2d--
