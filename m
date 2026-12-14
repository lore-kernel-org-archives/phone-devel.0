Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234546;
	b=J9jFuImP/L3FsBLmgMRCA/bXGKHmqxv9sviXgKEzH2ZlmkFpNpDyTJS80VWD+wyPwdrU
	 k/9NGRacFKGMWQOE+77ermlMf4yOMyb43/nTuwE5qD603Yn6dDZo3Us3XEQp8ywK8yjsu
	 7EySnmKyB0BrgqkktJSg/fw1X6iyr+6qy+OaEyQym0g9LrKgWYv7jNpHYXxnpjJxnUx8S
	 If8t28bOW0iaGUS8AKSUwxPYKoiWPhO1SVbL39qSxAcBSmTGAQrM7G7chgFwicLBIM8A7
	 eNldWfYwIPngFRYY72qtZjjUhCZUmHgyZeYaefC0bw6nup8GtWGpnb3k4lej8bbcxEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234546;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
	b=jIjEjWEUpZnUrOwcuMc1daBZp8x3+xbWvZsKd98GaXqQRkK658axOMJkQwi3NfrUK91z
	 im5eyecu6LQROhk568vF4CHgRAVFywUO3fvBROjYJC+YfBAjo/1fnKy+uDz5SoZyWNb6A
	 7/H+jKQUMOpz6GhK33QObp9OquRWMbzBQhwzSYz2VEn+n5Ky4PS1NurYRQ8GYbgsf3uID
	 0rWkq5d3hZRHpPS/5+DWvesjxcdXVfDqkWl6K61Wm2Nl7DLcG/rAhiogo2CHiNO1bd4Gh
	 UZ7T/8Z9cmX4BymZKhrs5Gjc3qjlIPKK4KvjRYG1n9jKLZQ0kdfYRh2RK5oRxDkUoxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WAWsntOr;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFB6C606A32D
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFB6C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=WAWsntOr
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo2025186f8f.0
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 23:49:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234544; x=1797839344; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=WAWsntOrgwBRp0daVeOqBH0hrFejLFkNpOKF4JKYs8mwuszVJKPek71xqhDESDMice
         PQ5muFA91DTIpDkPyDn46XfVM3uRT90Wem3+IUO1RdHFK9wLNTne/Qld+1ZreiRy1os3
         ha6LMIVt1VjraGC0SrkobQ0wfvvljSGvJ/mzmtIBNM2QnEfqu4zQq16WlZzYeMU7BV8w
         neM4OPqeteb1EZ0i7ehskF2vDFbq9tgU9g3GBKmYWgtK4a73+qIsmGs1ScEMO4YxRBve
         n/g9Tb/XXUs8ghTfaXjsbMDLzz29INw83i0LpR0K4pPWG1PO07Y+IvWsR7BSQ1o+gAVQ
         EJlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234544; x=1797839344;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oRi7Gntouw5XfMxEHml9N9Ok+/z4CyiEYhh3kYp/QVI=;
        b=jZRGNQRnd45B2ppVQ2je304h4jEZoTyDZoC3K4a37SCfOHzrLvmbDmUiQJFCVo30gf
         EEPbx1RdNcdkTZHgI86YR5MjWHc/gggbnrXqunaM5cMA29SumYYC9jdsuK1BeSU0RE3A
         E4U81yihC37kTR0Y38shmpXYcNZRxKYq0fTKNIAPFK/h9Yk/fti3jpBwpnM4DG9hsODi
         6wgFZ75qvRZVRZ0362jCjIoQ9PfChhUJs7MTYMQ9jyKDhe//SEI1DOYcIFxT/zWxxh9i
         bl70+qY+yxiI34KE/ulvxcd3EW4CP5JZGHmstY3mY8EQfE4bS1C9EDhGGoWlUJU8xcPG
         9WZQ==
X-Forwarded-Encrypted: i=1; AL+hErGwHNp8I5epe74Zk45sk4WfCWW99C+QBdbAziaeKLcO1hEN5Xz0uVF4HsXPTVufVjM1zJEV1P0YCQ/zIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFa8imt+EIlocmza/2bkiqnK0akRK2STNE+O8oS37nuAHr6iohZ
	0nKx9RmslJ0ZA+7wIng7uVTY7QMyCt5ApxDdlzgjTk1/yjsHfC2dT5zoAfbHjAub1n4=
X-Gm-Gg: AZFdTZfZxSDMXsshplHmcjs/9YPZCbo7KmQJgTKrVgSmfIgSpkYLM9v40tR4vPsjcF9
	CzkeTP6yobWzup2Y0KZzTyHEZD6NskyCGpe/2FeEAdD6WJro9SXmuGkpjoVBa+8FcKuT83JwKDN
	NOVpix88XVCz2703X1fh965in1hWqNpZWXU74XLHuD5xO+DoAvkDoGbLYFppxlymouTqVtd3lPE
	EyqKAnk3eHTPPmajXVugv27bbno7KvtciuVTgVW8QOQrUbbseIFcqAoFloYIHsfNp+3u4+z9l6E
	MHO8qiJuoB+Pn3AYJwBOat8qCpIa01BQRqpOgbq/lFe1pqVf8al6UnpFMdpUnoXAHnaHlTgi23+
	oZXXzkN4M11o/SBRIenOZo4+vg3fXDn6xXU9BdQPNWdDgCCI4xKM5HKMUAXEfD3fT9Tb1iCG78D
	giFBya3UaLPTT0h+XBvBmmZe1d/RcBVvaaBRVGbcncJED1r3ATd0h4pPYSTjsPdd3pFzA5zr47Z
	zlTufCL5mS2W23SUeMmenO8F6D9nv36SWfS2d+XcoiJ8od+cYu0il0v7JO1D9xjld5/SkLRMunq
	o90boD0nGjDYpuNeSviA5iuPyQ0CSvH1sp/eJvqPAlo9jBEdB9G0SJ3BYNW1G7xciZ5h+NYuNtQ
	5UF6hE+5FD92keDGjrQpZtSNDH07jzheAa399xQ==
X-Received: by 2002:a05:6000:40c8:b0:4e7:4fad:79fe with SMTP id ffacd0b85a97d-4e74fad7d0bmr2582296f8f.1.1797234544163;
        Sun, 13 Dec 2026 23:49:04 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d9477sm8193528f8f.28.2026.12.13.23.49.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:49:03 -0800 (PST)
Date: Mon, 14 Dec 2026 08:49:01 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Eugen Hristev <ehristev@kernel.org>, Chun-Jie Chen <chun-jie.chen@mediatek.com>, 
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
Message-ID: <ax-fCPykuf7e4RJK@monoceros>
References: <20261213-aries-clk-v1-0-040b3aa93f07@yahoo.com>
 <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="2afcedp45ecf4wqz"
Content-Disposition: inline
In-Reply-To: <20261213-aries-clk-v1-3-040b3aa93f07@yahoo.com>


--2afcedp45ecf4wqz
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 3/4] clk: mediatek: Add MT6983 I2C, UFS and audio clock
 controllers
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:03:40PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>.
<linux/platform_device.h> already provides of_device_id (which is the
only *_device_id you're using), so you can just drop
<linux/mod_devicetable.h>. This is needed twice in this patch and also
in patch #2.

Best regards
Uwe

--2afcedp45ecf4wqz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn2oACgkQj4D7WH0S
/k4x1gf/SNq2nflZwi/gYdjGZChIn4yLgY7x0NXisbgMijPkTSSYYMBEd5tZEPTP
pOeYn3ze34fgWSXAI29KoktVEs8P0pVlkbpQMfrmwm72INa7swRbMcqh/GY9xlfI
1q23NXvqskCBA5W+SlVoo+tG/f/4y/l9kbLTyqY4hxAV7B702j6sb8CDpl2LKXOv
Ar/pr4sHJt4zS+oX9KiWfKuyhUwt8vjhDGG9MgFxBeMZbvpvCfqOGv8f8tpHFQOr
enA+FeU3PZuMC5PK/GfL3DudxafZmuVcewfoAxVv/D71gFpkWLM4S5xTkIs8w58a
FEtnvCMJLaHGRB4chduOwcJFuZVBZw==
=F0Hv
-----END PGP SIGNATURE-----

--2afcedp45ecf4wqz--
