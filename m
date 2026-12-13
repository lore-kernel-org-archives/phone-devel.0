Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=106.10.242.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154429;
	b=WVhdTg7iT1sNQ5vz2L+JJXDzP1jtbKUXUhcBJZJ1MKL4YX6bvOI7/0RD+ro+G/hNrzD2
	 o/yF3emmiOFFmm24c4CgZBhLAlKQ9D0T2a2fJZalbPuX29Rxas0lnWVpBVqO4oVNB7GSS
	 XFPtTkI0f1SgAxAgxrSJpP96YNDflbh2fg3E7rgvVM9SyUPHCk5KkrVgZaypLANmhCf8T
	 Yfp9wWWkp/p6Ji5ZlZ/iet5sY+ySdAwn+Q9SUnUGXHA3FNS8zvdPNUvZcWDVkdEnj59br
	 jTVVpD0KayZ/TMBVqANeLJ23tJDUiMUus+tlTdgaq9J66GkyAz7mooWA9+ovzC9VBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154429;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5EFQfinBI2DsQ1ZQWGbpYJETC8Y7k/C6lNLHi3WjYzY=;
	b=x4mgzN7UKZtLdfZvnAAVMlc8H9EX19QaR91vRasbV6Z65IulqyGNTNquQ41tf0vD8hXl
	 +I9aPCvXbb3bI7LpAWXylVjJQNNk9+ZG7Yd3J4Fu1MWbTrDmdPHhs5n6yxOZ45H9x0dyI
	 Wg6/Nq/ClsJqe6mG82P/9xV27uPNX1FqiR7zJJDC1Pb6n/cXPhzPrQ3Uj9bkQcG+QYxrJ
	 5AWhkTwLEfAZT1+O61r3HYOrU38NNy98WSWHthlbTrUwGXn6bgDHkALVGKPQ7CTewy92U
	 STNHqtQg/339X/6m7bPhkJ3YC0iGkS7pPedkzNj+g7OqOfGbON2xmQgsN3KUFjyDihg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=A7frNsl4;
	arc=none smtp.remote-ip=106.10.242.37
Received: from sonic303-20.consmr.mail.sg3.yahoo.com (sonic303-20.consmr.mail.sg3.yahoo.com [106.10.242.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF715606A31D
	for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 09:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF715606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=A7frNsl4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797154427; bh=5EFQfinBI2DsQ1ZQWGbpYJETC8Y7k/C6lNLHi3WjYzY=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Subject:Reply-To:Content-Type;
 b=A7frNsl4KmsF74MEtMSZTw/lr1DaHD2H5D28lMsRnIbXV4hnXT65zhiEH4zZX6v4mbZ+43TOV6+
 b0jR54RF1JzYtcPUnXJd9gJ+kVXfr69FH3/v+ASC+Yp7KliBX8zpChI1j+Z8G/sgZe5TRSjxPKJ0b
 V6V8Np3HF3b9thKX0dYsIaK0sDLB8dQ9dBcpUlAvNBMo5Iolcuf7BGbOtZC6j4ejgAzPTjhIGFS62
 GzKGcHLxr1zZwlA3Xi+4jvaNUwM20cGum4qKWkBrJWrr5emzrnGSA0xt0VSbK5MzFORzQsXwzxjWo
 DDDkOn3uzQ8LVlzKcMYF10iUYD7qN+xx6C6g==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797154427; bh=DSACPDS4APpG72vY9IbL9H2VuJgx3umxvSHElEvs/oN=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=fupnxdQe8crooau59ZcsBCteqYF
 QyW2XA42urdGgKYc+PdlG5J0HVRGM+JfJYi1gt8V6SICxPOXma9jm37W1HWnvz4H3ikG0K8ZVXu+g
 8UkT+bq7kev7TqRqykW7uNiLI7dyq7tOJhKVKiG0vHjewzNzWMsPtDtJIjj+MLsalfJr3ttijwd56
 US5YqglbSP0ukdm/eVsqbcxDXCIYYhJQz+cQ1MUEaHCkroZUombWyotnz8RbgVPViDbkOHlmtmXla
 jb3FUP/963sNtTTue0rwsWN3sqNBnuX6BYEIXwsGQ4ugoR43QkJJD1HVAUXCqhh26k9DTdJwBNtp1
 a4iPTQw==
X-YMail-OSG: mT2WTtoVM1lN67ROgTtErtGt58fgfWhn7S5Qs_EqggwdMSDOOBASnIlQmvi82bU
 LVUSY45JtxdpCylg_xx5klucZTCDXy9k1NvYB4UQApVqC9xoRpEAgcYBc_UGV.UAOaSvTMn23VpS
 PcOHaCkyynRmWOkU0vKiNsyV.P2Xp.E9jEDLqmqXBPywY8C8gRv5IQu_6Cfsu8srbCPR4jmW.3l6
 4AdIc_pdjlnGFpZHz3he65rg3q_EK5GnP_f4ATXcW6s8lwu2SEa4e0r9skwjAjlKtUGzvDdeIAT_
 v.ZOil8h7fWXbNMeY2R1vYFXJ0fY13ewiIWM787WNTKHDAAecZYiW7...FLyHI5jvzX2PR0nib_I
 kiO0cChLn15kD3iJfHc_pMn0vpdprBe3o3uTM5jTH3x8CUHtY51PA_pLTMpiA5effjpcEqo4NB6B
 NNe6qHilIOffC_WsqpezlsBKnuUjstLLp_0UzDVnBgCDNMxnv4nVD.k.DoF5rbbtRGkcMS5zHVoI
 0tOsu3hSB.lYm8Z3sMTMTk6JVJhI8zjMSRyykoF.08qKkFfiOtXxx8.9k54.vYWddcIYlNChbeVq
 aDvGAWtydZcab1VCcZg28Q7C5517CsShr_dYlmxV7vkfm3dQuwc7wht7gIBJQgmkYvLGEa1FSK3O
 RqKVdSUs4k33ar4nwlaRjrH5LtMiqFLxQkJV8F05829oMWwbIhOkPp8T9Bpm2PAwom29QTvPtIFs
 vSrPXW4Jnpm1_ic2MCmUAZ5T4zIlmImArQYjwXumd3ePTuMZl.tU3I7Jswcz2M_tTpRiOWhv0JI8
 YvvcGqu9Oh1Ee4mFXnic8tOyCykC.hob.U8fdD2ZpedHqhveOSFSpPWFjhhcpz_YxwhC7WNZhK5O
 rv1qCwS_AnNvyq2d556xrAueJIMss4t2C06DF.VB7siW0tlJIz8yzz_nSoAOJXUiqLGK0LhrThU6
 XMFEsEOs8YtPPVADI7IbzW2NQtOwoCxNProNfG1udRPqZdlWzjBOZmMFWqADYtTtDN0sgCu69W02
 r1iwgwTuNU9JWP28Ny4jDZIGmwpUN_ThBuXs4wfBSOOhrSkFxwFM63SuSZEvt2h0K.KLbb9Ech49
 MznvAkkFUAnS1StMFFa.PvrzQkpIW5dzecHxqe2CIqMPAzNYmIq6.oetS.0om8Nxzh3TrUsgTB5v
 OJXS0Tm43xQ7BhdAUDzQCxY3NrvjhN7dE63D4FjvtIlL_iuN3fbyAosz2zfwXkzT1BcSesWfXeMN
 b0gfjaoyvu6p6jPzlaNVPvp_HjDFEXWnsiDakut_OC2vgST1Et74U77yEwpjirpl.0S5UXKiJMr2
 ld2E8vDNerjRiq.rIflTy8dAztlnKkWsK_5T9zlEtLbVJ7Rk3Ev.wOJQKDwtQYgRq_OTyk8_I1Wg
 cjuOsenR1b9LIvZ01eGhcocugmH5RAs5eU446NCCeDISPiuSuvxXY.0hp1Fquwwe1fkhr75s6qAt
 Pn3zQyWwXqN9r3GsjdEL.tdTfoYtRqxg122KzAVA6nDLSjzgfS8da3WRBfRlO7nxvPVg7dM.kylv
 PyEm6077wAS7jfdj6VwQ8zv0iWMbAZu2Avi8o9zfWtowgRDx5uxQAppf8WBo_R5Ixx6kZx1BrqGJ
 5hxm6SmpZpFI520w4XsgK1GoAnNmyNj8.RavNUbpVxL0uD62CQ6tiiNXSRKf0qqLWQ4GzhDRYRSG
 ctVvhRd5rATrfP5lkubpzXHez3ebLYIdh6h00s.93MsPlyKQGrsYV8gxcmWZRxrUIi20dID6Sjeb
 IyAkGFUSW.SpO1VzECyENO8b6pY45JJhJ9PjgOLZ42.wXiwYMY1HHlw9lDYQFRgmqspI5ek4_w3i
 tKhP5xvZfTnnSwSTIB0C475t.B6nC4DC990x_zJTrzyefALtQ8PmH3txvSEFkRiLJRA1jNqCwEH9
 tx8qATQS8by0k.6OYCjZAQcPicrOs38qK2ql3__kk9NjP8FUUnyuCPLY4lSF.MG33Lk82gS4Xk.r
 pBkF8188P.SGZRqpEpuSNfA23aiG1pBgtexEDGJEFJQIYl0BUFuxxRAY9tcMyddfvHCGNc5OqC.B
 CLCsA65OCJG5ViXPsFCJWFQCd4Q4P1qxmzLTmNUh7NhK3b_pMnmyNGSNlvEq04Z8iZkhJrvcauB5
 3rv54S6rFnmYZhOhk0SW5V6t954oI9F0qk6urlO4tSuBVqPxhAJQGYVlzZuufaEUX.1FSfkcRx1X
 aKJZWIDIOWyaA9ODYKRwU7voTK6UgHhTO1YAOELxIMkGJ2wVry_TnislDpw--
X-Sonic-MF: <venkat.yadlapati@yahoo.com>
X-Sonic-ID: e3c1edcf-abe5-4974-af12-e86338bfe244
Received: from sonic.gate.mail.ne1.yahoo.com by sonic303.consmr.mail.sg3.yahoo.com with HTTP; Sun, 13 Dec 2026 09:33:47 +0000
Received: by hermes--production-sg3-5ff9d6888d-pz7qd (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 0ea24f6cb3d648deb4c18e364a5ecd26;
          Sun, 13 Dec 2026 09:33:42 +0000 (UTC)
From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
To: Roman Vivchar <rva333@protonmail.com>
Cc: Chunfeng Yun <chunfeng.yun@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Neill Kapron <nkapron@google.com>,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-phy@lists.infradead.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 6/7] usb: mtu3: Support VBUS sensed outside the controller
Date: Sun, 13 Dec 2026 15:03:21 +0530
Message-ID: <20261213093327.1123580-1-venkat.yadlapati@yahoo.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com> <20261213-aries-usb-v1-6-6760cea7bdb0@yahoo.com> <8ijoRCya5a6Ui6CO0cAqEi1rmh8EvrWV1gMYvhs0EnL1Um84ZcnJiI7j7J5h3IXQSvpiXqemjk93VbIDVGP6TeMqtuUlSwuFICyjjJK57cg=@protonmail.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Roman,

On Sun, Dec 13, 2026 at 09:17 UTC, Roman Vivchar wrote:
> This is the wrong layer to handle this. Nearly every mediatek mobile SoC
> since early mt67xx (and even some mt65xx!) has this exact issue, including
> many MUSB-based SoCs. Adding workaround in MTU3 doesn't fix the problem
> properly.
>
> This should be handled at the PHY level instead. Take a look at the T-PHY
> draft [1] and check if XSPHY has similar way to force role.

Thanks, that makes sense. I followed the MediaTek downstream driver,
which forces VBUS in the MTU3 device MAC (U3D_MISC_CTRL) for this, but
I agree a fix in the PHY would cover the MUSB SoCs as well.

The XS-PHY has the same U2PHYDTM1 register as the T-PHY (the driver
already uses its FORCE_IDDIG and RG_VBUSVALID/AVALID bits), so I'll try
your approach there: force VBUSVALID/AVALID/BVALID and clear SESSEND
when the role switch sets the PHY to device or host mode, and let the
OTG mode drop the forced values when the Type-C controller reports no
attachment. If the device MAC then sees the session end by itself, most
of the MTU3 changes in this patch should go away.

Is your T-PHY patch going to be posted soon? I'd like the XS-PHY change
to follow the same scheme (a per-SoC flag in the platform data rather
than a DT property), and to point at it in v2.

Thanks,
Venkat
