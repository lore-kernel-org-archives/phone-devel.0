Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796773128;
	b=zBQO/JHWlrlJ/5b9c0GVbIlUD5EzeKrHkC52FOeXQw9htsA/8yBgE0AbUJaO5Yn9FbHb
	 CsdEWbLzRJkX/cJKgSd31hdtHpfQqHKNdE/Q99/ccQoJdIjRwKI+FBU6qDjEhFCg5GtS+
	 7gxdWWcGhK8KZYsjjTWwBjkW76eRo/fiPriEzq8oI3rpruopSyOQQUEdFma8GNFOdN43a
	 lNqV1smX/W8uoQms43hL8lVTT/BflvnB84USRfeLRgHqiV2aI4PcJtw5s/4SwrDrqPFjb
	 MqE5HSpUDC5LhqEocxj6q9cw3/UXJ+ntGOrjkSptc3Lrdss7G7DW7UjmJmgGAO7WEVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773128;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=RYVJwsBJq+oEOfWjH/lk6x5gNB7veg2CBFH9juCpnTY=;
	b=c7+UcZayZUnsYfhXDSLZFeVZCgbjmrw//ShzHdhas9RP9q5XmGZbBjLd7UtZ/nX759uO
	 alNvJ2nH+t8gyHecUR5Vl44L0+5shaxBuL2UMHNe0P8xGykJO/7/BsYOfrQiJHsOiFp8l
	 2XvvVPVBrQjKiysb5PJdPC7kkDGYK0+0dVnSZHigUQlUYlxrnos3Xu+0egoOUmfbzC8a9
	 GJU/9iTXpJcBrMmVihP04ZXiYOqrfONw1gMSH5CXvekDQ673gPbCJA/EyuUsd+98mCIVU
	 HZ6oCfBvDX232tnCgrRFbAh5wthkOsVL6QTz2LFE+Ihny0Mfg7f+WXNyugDnqWRlFpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPqCA09Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E0C606A31D
	for <phone-devel@vger.kernel.org>; Tue,  8 Dec 2026 23:38:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gPqCA09Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 905F11F00A04
	for <phone-devel@vger.kernel.org>; Tue,  8 Dec 2026 23:38:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796773127;
	bh=RYVJwsBJq+oEOfWjH/lk6x5gNB7veg2CBFH9juCpnTY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gPqCA09QxMA8mcuoaYBqnQU+aKZmOPyfB7CQ3Wi1drK0quw94yVAKr4QjhTp6kERc
	 PgwUZW2t/FOyMT67WXb/u6iWh/hotm5OgpIglV2LwW1NSW2hkdSSLRUc585f6cesh5
	 NfmlwfiMFkml8E6kfbkx6/bXw6qWNH4LsjjQZ8wU1mhpQvHFVgxng9260yPZ6f37N4
	 3F6NpP10zngFio5jjIkCMQx1IimFD8my8rDJ3n5rz9cGIZ5mIvg7hI6shCUy2wW9j+
	 iP+HyA8vSQWFUDRbIgqUAavujN4r/B2PlrefXt1zEFB0xq7AJKYAMTd/bRjloZ5TVj
	 0c4XQ80D4gCLQ==
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3974c774fso113284e87.3
        for <phone-devel@vger.kernel.org>; Tue, 08 Dec 2026 15:38:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFTHlVIi/yyOp4VtzM+ZN+IWAXthFHFbmovzLdcybqrIv5Jh4qg5LPIhDOHe0g71jeYlpzqwqMFAKyq1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGkUfphkbAW0UjqATkpKPUXlPenwObDrSUNla1Q6xOozVRBYE5E
	ta2y2uSJi0q8mBdlA1t4OeLtP4gSRwRg0RxK+zNLgcaWjWj4m5w5TZ02j/C7mGRi6WgpSGxTOYv
	b21mnr86bCzUEADOz7ElkpP/w2FF5q7Q=
X-Received: by 2002:a05:6512:3090:b0:5c1:53bc:cb65 with SMTP id
 2adb3069b0e04-5c3b4c7b5f2mr182349e87.52.1796773126388; Tue, 08 Dec 2026
 15:38:46 -0800 (PST)
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-max1720x-fixes-v1-0-8fd6760bc8dd@ixit.cz> <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>
In-Reply-To: <20261208-max1720x-fixes-v1-1-8fd6760bc8dd@ixit.cz>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 9 Dec 2026 00:38:34 +0100
X-Gmail-Original-Message-ID: <CAD++jLm-QVcpKDnXaf0d9CeJ+k0S+S0yN4vKUtnaR07RHREFgA@mail.gmail.com>
X-Gm-Features: Aa3M54r-ABx-O_1sazu1lxkI16tcuc1x7mmdZO6l0MinbnWqDlufbW4SmqU1g9Y
Message-ID: <CAD++jLm-QVcpKDnXaf0d9CeJ+k0S+S0yN4vKUtnaR07RHREFgA@mail.gmail.com>
Subject: Re: [PATCH 1/5] power: supply: core: report simple-battery
 temperatures in 0.1 deg C
To: david@ixit.cz
Cc: Sebastian Reichel <sre@kernel.org>, Dimitri Fedrau <dimitri.fedrau@liebherr.com>, 
	Dimitri Fedrau <dima.fedrau@gmail.com>, Thomas Antoine <t.antoine@uclouvain.be>, 
	Matti Vaittinen <mazziesaccount@gmail.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, linux-pm@vger.kernel.org, 
	stable@vger.kernel.org, phone-devel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 5:35=E2=80=AFPM David Heidelberg via B4 Relay
<devnull+david.ixit.cz@kernel.org> wrote:

> From: David Heidelberg <david@ixit.cz>
>
> struct power_supply_battery_info stores the temperature limits parsed
> from simple-battery ("alert-celsius", "ambient-celsius" and
> "operating-range-celsius") in degrees Celsius.
> The power supply class ABI, however, defines all POWER_SUPPLY_PROP_TEMP*
> properties in tenths of a degree Celsius.
>
> The core serves these properties directly from the battery info when a
> driver does not implement them itself (e.g. max1720x for TEMP_MAX or
> TEMP_ALERT_MAX). The values are passed through unconverted, so with:
>
>   operating-range-celsius =3D <0 55>;
>
> userspace reads temp_max =3D 55, i.e. 5.5 =C2=B0C, instead of 550.
>
> Convert from 1 =C2=B0C to 0.1 =C2=B0C in power_supply_battery_info_get_pr=
op() for
> all six temperature properties. struct power_supply_battery_info keeps
> using degrees Celsius, so drivers consuming the fields directly are
> unaffected.
>
> Fixes: 27a2195efa8d ("power: supply: core: auto-exposure of simple-batter=
y data")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

First I thought "it can't be true", but of course it is true :/

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
