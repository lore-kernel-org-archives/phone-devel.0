Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038616;
	b=0pZQ3Oin0IEpi29Oek9gztqKTqcy0ARQsX00lzU8IjrwyV8qkgjb6TsvXcvRNQelJWys
	 P3spOaR1hFYQ5Y/IcXojuNQt9+qYdGhwTvIuGVZqkStZHhHrpGN/cZyVe+xuiFtepK6Gv
	 CwEE5fe4p5SjG4VFL7nmeslBX9BQyUZdYjUJVy9A3136q07iaYP7WKjmobk8+ktXFMvDH
	 h4b6Ysk8va4UjI1KeFGYVKiFhXL6eEgY2jY/fUyvxTvL5WafM5Vc1qq8i6g7B5/2o4F3k
	 yS+bCbwVUUiIrsBIG1OPE2a0v1OkTCfRoMZX02zhoKxo+dxHyUcE9sEEmk06vj2RLYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
	b=OWhchzQxTjX1tv2gcJ2tOi15/ymnvJ/rH95Udzng69QxW6A4EQuzFgkIrrQEzoAZ2AFB
	 lSPEhKG4POieOI5v2Q3zqKhjE3sVQivbpHSFsEJKmdG5x2J5SaBxVetrebzJT9kcZnt8r
	 ZhXVlkuSkakHpHKsV8RdEhjRi9xA+yJBRGSoDhUvmLzJ6I8OSQ2CMcgu25eUrwHg+G2yl
	 bjcYXqGvCUg0zJ2utTwAvkRcqu/P/UAiVPEk3BQgE2aFEhlM6+fIQN77dM1SV88g1rHDv
	 9h43lzjh1nvD6ZJqs6Pt9+RYWn9gx6E573iQiAQMxrFxKaqL1QCMP8UJiLlrvqob1sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A+mWuGbD;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BCF6606A33A
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 11:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BCF6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A+mWuGbD
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so105913325e9.3
        for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 03:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796038614; x=1796643414; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=A+mWuGbDASlzie8GA6dU2lhlX7gW9v0P+KF+v+e51TkuqZWEu1FFCBU9dD26LggQKc
         nJfjRBY96dm43w9kHuiwXDoJKW22wdYzq91QAjZRD9pwtEGeSoisDxhLKkVYKwWug4Vh
         YPnC8bgh2dHdggODOdyKWzRrjA4T5a5AWbIwebY2Kg2G7zK3R41wiz0hGIoyCcSG1a9X
         GtVvptCFwNdnEjgEkddn5+p3swM72DDDFHEZkEj77nQKISnTw70nYdztVlHsJAB2l8Vn
         xBudalaj2qST5ZfcIam3biTp3/8AUr8ZBO8Zd6gJKN0EtbXgaKYNa+Yb/tZPcDQXGTeN
         vuGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038614; x=1796643414;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=Gw0iL6KoaMl642WMA0ycXaK/OFCALC4Jd8y/Q+NVGheBb0JGv17SRHVziPVuT1IcLc
         hPPaJjRUsQ6m5pAj9v8zX5rCnm7ddgdvnwuNgvp27XLdoxs70ku9lQnkGZAXZh9TDoXg
         sKHpyNMC4TZyl3xBdCg7JrGmj1n1sI7oclTeHdterj0Cf8YuyJdxff5Qe3fVuZ0wzYk2
         +FCZTudT24BZ9BYM3J3jR0/CAPCHeEGPQbFqFvUvP3vfIqgTpUxh3i4X9B3USaHL/Cwa
         Z+9O/uzzwJpsJNF/hDhrPZfEH9q9F3/rAKqyi0nG6N/rbhgk1brsLHFxNEcuWmki5IR8
         3b2w==
X-Forwarded-Encrypted: i=1; AL+hErGLmDsW94+9Z1Zda5GMqL0ldjYZMQmzk+mj+3CLuCPo+nTFuYmbS2/BbeMJnReYqEKyX67OlzZN5jvi1A==@vger.kernel.org
X-Gm-Message-State: APuU4Z/Llk5DauZKJ3dT7insGeBvHSsPeqxJvpgrJLEo5Wyh/WnQhdso
	XL5q+INn77NJ0Ftjsx8EigKVWGp8o6OilXPj4anCuvEeEJ+bv3RDSnipXBfv/r5aPKU=
X-Gm-Gg: AZFdTZfuHasNRK1x37yuszNOaQpJFmeLHc/5Y37NN+rn6w85R7SdAtfuCZYo3NKfXi2
	vzmMR3YclIlcZ6a65fIummwJCvwYlBH26DLUI5jdV3AZ5pZynm4iYSPxQL/GpFROb93NUXfkZBJ
	kOocppPdZDiTBdhwSTdjgrSG+B9ROsMbB9/iC9BUBQA/fZSwwzWa0p5yzTssNJPIsBIVFoqtNJ1
	37a+4wpct19GjyMTH4KG+QXIcEMa5Qwea/RF8L2IUWFihYflll51w9kPo0KfLqnuejJXL7H1u0k
	JLh3w7nv3j1SDm4ip+lHoP1k/dFZkmycVrEQ2i0Cb0IpervqeGdCPBc7wVn8G3qWDaRp9jN78UB
	889Pbuy+wQE3w8gatGbQeZCzSIUioNXmqwh2hHiwH/luaWxylGc745/VkhFJWh1ah89KxKK67xt
	dSXrEl5idGdG2QgNV9okfE7S9oUtosqgvttZRSLEbZBlNFlNiJ6HrVcz36H4kP/ckl/C6uFCXIk
	1GxXc8E/5/SjRBLNrwNqTOvwYEHqHje8zH6hkdB/1Ou2OAi607W+IBhAVbsTwVxe+oZAjmrXql7
	jJkUEQnqSC06VKwZk+uVfd2vF66ZQ3pw+QWZWT7uZ5KdY72HHSP4N4xjlKduyez4Wzmlj48WLfi
	zmAj3kbpaXQPk4lM=
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr707595735e9.21.1796038613837;
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab65cb42absm63730491f8f.1.2026.11.30.03.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Date: Mon, 30 Nov 2026 12:36:51 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: david@ixit.cz, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1fLOwUFsNHaanb@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
 <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>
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
	protocol="application/pgp-signature"; boundary="udh3pwhezvgxghlo"
Content-Disposition: inline
In-Reply-To: <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>


--udh3pwhezvgxghlo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

[dropped David Collins from Cc:, the email address doesn't exist]

Hello,

On Mon, Nov 30, 2026 at 01:36:27PM +0300, Alexey Minnekhanov wrote:
> On 11/30/26 03:13, David Heidelberg via B4 Relay wrote:
> > [.. 2136 lines quoted unmodified (I hope) ...]
>=20
> Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru> # on PM660

Please trim mails to a relevant part and don't make every reader scroll
several screens down just to notice your tested-by tag.

Thanks
Uwe

--udh3pwhezvgxghlo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNX9EACgkQj4D7WH0S
/k4hzQf9FhepQxtQmxB4UXyJ3iBVl3mdGVXKptvHjnwKETjSMblPGWAloQpdgi13
KrVQOOKLmM7jp9xzyQW6mdjO3L35ic4f4uDIJrCwNBkdaeg6w/JomcN7P+rOH0Re
1rdfYGYjLQNY1dYy/2MW+CHAIE+0hvY/1WvzRkKUTpQHhYtazp8ij3kQaz7E1vx4
imGkwvZCMdqlgAKYmM7rP1f4Bn5c+oU7c3E7XPApiH6/0AK8Au3PAq1XaEZ2Sta+
ZxRJzA9povvc5pg8lgMuRRXl7+89pOUuOQ3X4LzHDYS6B9EuWkWQcGfsmDZ76+ji
lT67C/zjNUHfKKgiwpF1UZy01oVYvw==
=+H60
-----END PGP SIGNATURE-----

--udh3pwhezvgxghlo--
