Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797234616;
	b=3zyfzAUy74TCe1FeVdyiNTlL0YEIg81ptygm/VLGVjSJjXhdHmH2IorPzfJL/nORkUoM
	 VrKutlJB98M2yXQFUukQfggOa0JZiF5R6FbTYXzrnaoPj2WEi9/60zxZodIb6sIV1E6xR
	 9vrqVKqDlN66HMfTGKM7v+oECfqHIEGXBnI0MdKM8g7YrMP9imfmsIbObXiQXIaPXepkX
	 78rW39QCGDJnBk6vqvljRe+ttOPqjnmGuWTfBFoLpPStS2h8gco/QyJBYLtNqFnOkjYfI
	 plYxLH43/NxMtZCXHiPPGHNo510cNKWtdV1QHG72bycwggPk7BPdkcbA13lhQo/R2Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
	b=Ym68M5Ew5XK3kfJd9UNIaCi5cbDzT0dfUr9Va7467d8ZhGqVIEHXUNYWozsJPhPDr1DK
	 1Eq3fAgvkGwEMcGIjqCctum0IgPvaaCH2ezjLguYFbCaeoCwvLHttOiXHsCvYdzc3whOu
	 XcQoBvzaEsOp0sMcMaCR0aTy9+4LQXha6OtGlCyOBQvG9HZiTJLPMlpgz8Dh3+Qd43KPQ
	 G5MSvdFNkb4hPS8dKrx8hQrOmrPGfeHlPYlH+I5b8DPu2GU79UTet2ZjyMn9yx4nP63w7
	 1I91Cdy73IFnAYwTBTWkasmN/1BRKuXiHZkVEATrq3JSEDbO3joy3u4dAR2Wl4cGTfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mh3DTH75;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8230A606A32E
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8230A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mh3DTH75
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso21317425e9.2
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 23:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797234615; x=1797839415; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=mh3DTH75H2aot69Byb9lKgwRDc/KD1jWlxSu7qKaNZzt9C9Nasa6+qpB1lqOBaLyRz
         iwrkpBerBDrbUpm115QZ93MLsgqezonlNSAdwCwX+8uJKOzlR6jtAW77wsi9gyvhjd6Q
         IWV/aIKg+as/09mINSE6cnRevFCZVCHb73Qc+blUKd77jGqWff2YeE06p1D21Lg63jSK
         cug1XRr5YJgojfhi5g4lyoLx985Ilv7hs31o2hWQST27XaurS5cMobE7mSdE1DaM9jDz
         8tXcT6E6znY+f6JYA9PRxmZa7oujKOR20hsGJWrEaa6U4w4ehtlz2U2bKMwXkglLe8QS
         2xsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234615; x=1797839415;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgVjSprgSKhSXFAJfNxmExxfvhwPkfftgz0oiHQTXwg=;
        b=FnTyt3U25285mVlooDoO5fT03Xo/sFw40N8LrXDIItyduiL3GSObf/qCJXledUW7qp
         1bMyum7c+zWBHBxmTW78E0bdfI7YBOsv58BCC2wxVmAk/PUPdnCORJVbels3/vOxEYQA
         IHHMGO3TXjUlR/wR4vq+PMhGWQGvY3WhlV7WxUXwEDJm2AofCs1KHDUUvGXQ4OtAXz6u
         MYR9RokL8Ml4JeTPO0VgYfTS8iYBRkCR2vVDqrYawQyMYVzVjdLr3d09dcC8PoP+Y5Mk
         WP270kQOV8qlpeumjVdMgaaIeo7ixgCsujL82/koGlovrQkaiUcnaXuSk1M1vQS7w5wb
         0eLQ==
X-Forwarded-Encrypted: i=1; AL+hErHmQVlczZSyas1G402pyM7IVLw5DushrX3+Oog6w89pJKVmYBO6lMZiT+kmxWlEJb4xGHWVM/aHeugElg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+QnQEjMPvf6fNmWgT1y6DszVvzU0IWjX3EKqS02Hy91huY0ZSu
	NnQIvMShutw9x8SE9DTnRv3NRkAFlMyguHasuOxCo07XsR4YR/APY5yeXmRHtDAlZvI=
X-Gm-Gg: AZFdTZe0mCkAZHQo2Jd4DrB1iZOyCfuwKEaDJhI70ttZDFS9m0QIGfLpI3sXLDIP+++
	58Zd5Jk2mG9jZBzbmGZLo6sfihlDd4t4NhailOGNJfMucZj7r93bNuz45CUAy9dTLXjRRgLCRyl
	93WoxOZ5nPF5XMvtOl9e3FjNp4Mfresx8CujhI++MCXlMTEbTyk+pSuGlFA5LUGmJxLYXL434bm
	T0zYT4zX4UwF9YbOad/4MA+MEMsUvP6VuXZmbOGi1EhwSyxMSGGBCPNGxzDo8X/v6cVwHA1G2Oj
	/q8LpG0pQ8uijcmppJAwbq7VdSSaWARptqqrpCPTtCdnZ/vZDSWfxjbqvUWpKDI6QSd1xoERZNp
	4DsgkrnZMsfZT2wBUFYv6H2mph/RO08Z5fKqvc/1Lhkzd46HnA0Kq9VMJfh4YHNMdjFbfPwrtQb
	PYhhhNF4WztmBZLxLM9ndJo6Wo9fwsd6iKXHkVLeM7FUfQsR44xGL3Qr7CicaY6WBq7zTp9cfL/
	N+jHUPoW3RA6x3+gtnijKxr/uB9rUqOtgswgnIt8DjMS6ul9UWbI6nv5OwaIuzzJp3WBv+Tog5/
	oFa46U/GDk/yQm4BYyG1ccaSXjcJGRhaSwsfB7Aljgqt2uRtYMG9rJWcJuIMuNXtrLAfxGrIVdi
	bhFsV7IsgaPyJf/MYhRRk1q8eGIKOm+zggSs5Ng==
X-Received: by 2002:a05:600c:e548:20b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bc39f8ebdbmr44643465e9.30.1797234614863;
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7acc02sm247573985e9.14.2026.12.13.23.50.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:50:14 -0800 (PST)
Date: Mon, 14 Dec 2026 08:50:12 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Jjian Zhou <Jjian.Zhou@mediatek.com>, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
	Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-iio@vger.kernel.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
Message-ID: <ax-feuhKmIGi6P5O@monoceros>
References: <20261213-aries-scp-v1-0-c971ecd4f07f@yahoo.com>
 <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>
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
	protocol="application/pgp-signature"; boundary="xfzwolfmk46w6trt"
Content-Disposition: inline
In-Reply-To: <20261213-aries-scp-v1-5-c971ecd4f07f@yahoo.com>


--xfzwolfmk46w6trt
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 5/6] soc: mediatek: Add the MT6983 MCUPM timesync
MIME-Version: 1.0

On Sun, Dec 13, 2026 at 02:04:57PM +0530, Venkat Yadlapati wrote:
> +#include <linux/mod_devicetable.h>
> +#include <linux/platform_device.h>

Same as for your clk series here: Please don't include
<linux/mod_devicetable.h>, <linux/platform_device.h> already gives you
of_device_id.

Best regards
Uwe

--xfzwolfmk46w6trt
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfn7EACgkQj4D7WH0S
/k6HjQf/QK/RWKTqwSeuEaHulwR1NwhY2yIydR03UjPQ5oUN2+/67KISvMGCCtzt
wBQwjUzzOZ0gJ59zcNwop9nGNiUM2ck5HWcQlpdmoZMf2LFrX22Wf7dYEWhmjbeq
QB8hs2j+rqyfB71YFokQ3TvY1wYs0BzevpBM3LF7kuiY8qEMRUaGZn4dly606nGv
5p/rK9cnjk92Xmu1FpMoIJg+MDXfFS/I8z6wmzwws12QTv46XTrmz5aM5uAwtR2G
PnBtIpQ52B1ri02YnTAzFMci1mdO3G7tJdkYgSYQWb21stvQTWSghGvC3FQ7W63A
lxY1MPSJizcQj2GudrLXqhmmwRVaxw==
=bvda
-----END PGP SIGNATURE-----

--xfzwolfmk46w6trt--
