Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031224;
	b=tq9eB8SgbACrGhGH41QT0lRdq4EyFdOley0V+Gn8BcxcoQm4KFPCRfmRFcJmejH6DvnQ
	 Q+hs4P7Pa5YIQ3oYC+4IXYerkrt3ubUZH6FtXrlo7n3ftKNPRHhuKtJDAMzWDleFLJhQS
	 6YmSsSAbNgATjJaqumA1kvpst4ZyCYY+wv4Y9nqFuX+YI+vLA7L9ObB3FfuPmfeBZrO/Y
	 B1Y4uoKYU/CbJsjjlg+KknNOE7+dPjVs4U79o9vDS8Uq4HrGQTHr1Tf1CCMJxFpBxUsx1
	 x5EMoHo7xDFiXJhdmE7cElHlC1G/1R+t+JakU+sXUn8H+n5JO19j7tY9kKijvb9BHEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
	b=qk/n7p66k2lJOrCS9fYsfgkoXtBgk07samEZMsmMzX2W7flW0DV/EYmhwxKAh+6Jbj+P
	 Dxnz7JCVkjw6p2he10fQX0cZAFdzIlc3RxAOh3dlRSXLZuZn71wHmisaAnDL5O9LSt34u
	 SbyJt6t2rg/6y5NDKY+CHi4ZSAuxZdUI7500AvYmihpXXHxjE5H5uj75h7u+OKRk+2I9t
	 7wmHfdDMhefEvncwFx6Kyg/x/+LPS7khUu4h8Mz+KFdhEdv41AWJuh8S36315RR9dZDqf
	 zNG5YAsX2U13wHrij50D0x9nJYJuvQe67950KZoGrDLL8GkQEMjCvqDkBmkFrv8hzxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cbNOetnc;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1016606A699
	for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 09:33:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1016606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=cbNOetnc
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so82983955e9.3
        for <phone-devel@vger.kernel.org>; Mon, 30 Nov 2026 01:33:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796031222; x=1796636022; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=cbNOetncd2auqo09tA0f0FkxacsV4IF+/IV8AHq1TOD1sy8Q0r10BnUeYwbJPktzcB
         X6ChX8FhDsx/eE/nZilByN8CqWHKCNa5sfknRPj8ouD06Plt1FPWbWTqNnqmU4O6GlMt
         gsfs/TDrxFuOwAq/VQn0NaNr7svaH6P548DhlDuh8g6IA3AzoGLzn0mwdMx7EJzjachw
         qt3rr4oNyv+btJ56DtregX/aTm1pLiyaY+TEiFiEV3/c5W1tsnvwBzJA3XAxzFg/tGUq
         R4fzYc80eoZJnIGyoAuyY3FwCoO0DiwgIR0hOclrlSVl6L4bDLk1C2kcy85wo9GDhD4Z
         fmaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031222; x=1796636022;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmk1CaPFM82kw6UQr/SM4MtKAlh07jh0sjQ343bSQV0=;
        b=ejugwpCeWGtgS2vpwuaG9XfO57ctkEfSeQ0qnI2cz9fHoKwqmDmai1FnafUd2kLOxD
         EU57mtXBMyKS/0GZLJqP/bAAFYhDhVk2GduojBaEGRHIQWj2iyHISFAdw/9wbUaD0FNs
         UKneaZLURKPqu4reyz2o78fbch3UY+Kgez72yu0u92vEUEokqcReAwcOjTEazW9UNI9W
         ow8xDySE9d6A06uIFmOmI3bwPp9GK1YT43WoUi7y03ZMhF+F1CKg92AkEly+BLZC87WV
         FzBfzRRXPSfYBQ4PQ4Y6k2yi66fcv1Vlqn79pnw9acl/ki++mXo1llFeJ1qWDgTipaOA
         gjkQ==
X-Forwarded-Encrypted: i=1; AL+hErGHhrcLcwVZxVqzA82vL94fNVgpvc/X/nvniubOMpoZcuBPAfENW26hiwR5t0Q+cx+5meTFh4CM+Sm35A==@vger.kernel.org
X-Gm-Message-State: APuU4Z91EWp7Vlsn7p8kOxJBJLHdJrao2zrBQ3SxAZxAosqnLQOJw6VD
	ydKWH4vs+9p0IPD/U5CLbTIytFPrBtt+bvFekiSxv10skeJLKDrkygWF4xRWfKGFULY=
X-Gm-Gg: AZFdTZdeeC5fpAmA+VRC8USy3FlYQb+ydN8VOu1FI22W8aZUeP8Zl8a49PpJ7C+nJVe
	Pq+E2K5tg0JAmBlw2IBHff++8ZS5hF0zdVzzK5bwe2JgtLx/h1bKgDgrfzEaatdSSpzGBjoOsS6
	Rea6UI+z6cIKb0cn6IyYfpouNLroeD7gZLTfDoJGkaC3FOss4VoNzSMYUwrQ1dqN3e7TRehMB34
	BoNGkKASdf8i1B9oUyB/w8ONr7Ns9Ocn0JdGrwNGiHc9NsF+ATP21MmiMRi8YPlB775TaDiKuEu
	afnQ95M50B8wHPOz00mvxC8aqsZ5an8z8nCrsmskuwJ8ni8k41JHeMO+epxFK8PdjIoVCcl7bqo
	XccEWzTnaQUY8+QUMWN3L8fpo8S3iAH6EFmBFDmuQOzz1Aqc6SZdrfqsXeJIkI1EB9UnE/AmOwB
	hIdRAYz/TwYpwgLhnPI5uIJMgoK6yDlr43Q9jGB0nTTAg6LRUNcn5fstsBpqIUdI6oNatDcZ8Ta
	GfN10OM2wa+JYAzqzf1TI11AmMTT22vEIE3y0PAmagsmTZaIsv8I2U1ahMPQdXzSdxuHc5I7qgf
	HrBCWR8WAcEujIQpknHGyyr8rC3wEgzjvzRrFXfguNYua94vImM/hdqdn3cuYQGr8sbw4aGCqHY
	2dxRTG5qwFioEVD3Y3Ut4NEUw9K7WRmLBJe6v
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr669690545e9.17.1796031222076;
        Mon, 30 Nov 2026 01:33:42 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab6bb989e3sm64820371f8f.52.2026.11.30.01.33.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:33:41 -0800 (PST)
Date: Mon, 30 Nov 2026 10:33:40 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, David Collins <david.collins@oss.qualcomm.com>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1BmxXL1y-JYj7X@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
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
	protocol="application/pgp-signature"; boundary="6gqmpodsjyzi4grg"
Content-Disposition: inline
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>


--6gqmpodsjyzi4grg
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

On Mon, Nov 30, 2026 at 01:13:50AM +0100, David Heidelberg wrote:
> +#include <linux/mod_devicetable.h>
> [...]
> +#include <linux/platform_device.h>

<linux/platform_device.h> already provides of_device_id without the
unneeded transitive includes that <linux/mod_devicetable.h> has. So
please drop the latter to reduce build dependencies in your driver (and
to not interfer with my quest to remove <linux/mod_devicetable.h>).

> [...]
> +static void pmi8998_haptics_shutdown(struct platform_device *pdev)
> +{
> +	struct pmi8998_haptics *haptics = platform_get_drvdata(pdev);
> +
> +	pmi8998_haptics_stop_all(haptics);
> +}

Is this really needed? If yes a comment describing why would be awesome.

> [...]
> +static struct platform_driver pmi8998_haptics_driver = {
> +	.probe		= pmi8998_haptics_probe,
> +	.shutdown	= pmi8998_haptics_shutdown,
> +	.driver		= {
> +		.name	= "qcom-pmi8998-haptics",
> +		.pm	= pm_sleep_ptr(&pmi8998_haptics_pm_ops),
> +		.of_match_table = pmi8998_haptics_match_table,

I'm not a fan of aligning the = in such initializers, because it tends
so be broken by later patches (or they have to touch more lines than
necessary to reinstate the alignment). Sometimes the alignment is even
broken from the start ...

If you ask me, just use a single space before the =.

> +	},
> +};

Best regards
Uwe

--6gqmpodsjyzi4grg
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNQvEACgkQj4D7WH0S
/k4q9QgAtXTt/n345SjxFP7FNSYEFuRlMGc+BkBt8SCg0GvpUoAKj6sPgUpSrqBO
aFhW7wKBaAbqxYonmb9i+0JjvpNTZ+DP0xjrWqxez9V0W85i2o489RCNf668wKQ5
fknVMXNZK3K6JK8UFaM0xKdRS44BClOc/ewz+fsrgWtFUCseoKmYLTZuVMjxqyWL
YQ2xKQDvLOzVHHtLTzoEb84fkj4bspslrSf84LPvlF7QuodvjWM1iAK3p9XCSTIt
SEQ2CAqCdF95T5V2cR+eMfzNUHR435JMcWu3Yq6iYfsJDP0V7X4lhXZ39AIFo+Es
BuSiaCCJ6TTKu804w8asiSrDWFUu+g==
=VWAU
-----END PGP SIGNATURE-----

--6gqmpodsjyzi4grg--
