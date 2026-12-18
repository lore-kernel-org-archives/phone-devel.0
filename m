Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605511;
	b=rku6IsDgfbC2v/Zori/OGsRvnBx4dLDBwruNsLVNVPnwnn+zWdlUhCnnERxjlksWXqKL
	 EDTaD5OfTqnU6CQTjanifxEEI55Aqus+16HPUiJK0xDIURs4KxmVkX8x/f/bB956uH1Kc
	 do54z2AV17klIEOcD/4N3RnlwjrLQ6OuVAC7zzzI64YYv9cuay2OUQW0H2Ki/ILO284Aa
	 Mq4pKUXShwRHVOjvKik/nJF4SOHIjJ7BtQ6KKrfeOOp99QvBE3iudK/h4dfIvnYYpfI8A
	 KBL/XaotqKzFBIXg3zwG/LNigv9Culw51nquk0HQLVKoVSyz4ftWiFasbgpXPr1GlLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=bb8ZVU9vMI8Rrc8ucdYmBVlyLku3EViZD7pR2uFaZyU=;
	b=sphngqRiQE5wGuiEOQjuxQehEr1UF/3CLAdSVrlu9xEeT60Z1iIW5yLFghwELHEuLwCg
	 v6XGRC2Xigvq2Kr8ISS1d75tcaHQiLGxW/LhM2go05JydXw+khMwmaNUJ8zEz01HMKxVe
	 rMSBKc2cl4Yr4hAIYG78o+v3k6X/p1SN+FTqap44MblYRPvDxwwo6+zy4j7wMgfNswLOO
	 Wz/sq+4Uk7D0cLt6Qc23M5DTw2E08NDYPuBuc6wxU9Vx1TOX8nJtXTP7wOyoMcoIDA+l7
	 xg2BZUaBgfJhuHDBK8YT8q7ngiXvlkkAZUHcXBKMIQ7Fyv0RFI/MAhfNvj5tVuipmIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=jygcvcbr;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2931B606A32E
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 14:51:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2931B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=jygcvcbr
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c55ca0025c1so355292966b.0
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 06:51:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605508; x=1798210308; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bb8ZVU9vMI8Rrc8ucdYmBVlyLku3EViZD7pR2uFaZyU=;
        b=jygcvcbrZfO0mQIF9Cv4rQ1+GKoqLMZi9WViQTUyOAzPe0G79WclE2WoOUlFM+BMJh
         CqScv1sX0zS730Fjf1mP06nPv6gx6cJZ0q2qeIChlOiBW2K8cc9+sDvULiwZ6frhpqMW
         vtAaA1NmjBpgMmqjRCmh68d9+Rjqah5if4ToKjtd/W3LPl5dhAYe4LwecC7XQSsp/PTX
         O9jhM07+3NWqQujRWodzUFu9ttVEdtPMlZtDHEP9ko8t+l+yjwJNe4ustH9CRkrmh6Ni
         j0GEgnXVqYZPOR1lIgZ7hv+nzBMumPCevzCuxmoREZ1jBtq55SD9ZEUU1gaGv8LOY8Dc
         VWuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605508; x=1798210308;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bb8ZVU9vMI8Rrc8ucdYmBVlyLku3EViZD7pR2uFaZyU=;
        b=frAfh20AvL58FoTofxJfWTj2FSUnZ3hgkumyQgBynEIMOcX5jnq1ozzkbogmXJYObB
         CPxNl3UZpZYhd+Tc3gB2nMIfz32jGYWqdbhIK/XiBkwPnYS+GhXmgSzKnvPvvoSqb1BY
         0FEpmMu7+tHQhgKsq+BvWOPvHcNNB/ifIGwg2HWuiSJ7gcQyW8uk5pwDqqdwylHWmuG5
         thuVWM5/psYnthLlrX9UdfDvGmmKQNh4+Zqrv/nrut6TwP4VfbeFZjFmeGSFuwZAk5U2
         U0imfU/VcL9y2bwVGGDFHU3Pfb7m4bz8RXzRlSoA/sgQvAlPwH/+6IJDMGJuzZR9JRwM
         ZCQg==
X-Forwarded-Encrypted: i=1; AL+hErH0aEKsuYk2au9Jfq+MWcqT5eRPQFOIFHNA/e8Y0X3fOlxg0ghelhU9DoIuN6I4/9OyNcUDDY4t1tBolA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHslhCs9RgV2t3aFr5GzelxfNzaUP1zr8MlzBBBAO9iJz4MfrGC
	hRLmMBL0VWSHdthR/Sztkc4/m9lASgUD79EPhPHyrzjtdvlbU8dllVttA8CYJ/CmbXU=
X-Gm-Gg: AZFdTZdfaUg2L0Hvel3q8SYQ+osPIMl7m7o2NF/5y/mudH/nOcTOC1ApGrbD+zN845r
	bbJdtJ81CEFuV4H4BAji0whDdPOkoEL2/WzlJXuGj1xafOPIeWp6BlUti5KyoII64T1oriCeaQ5
	F8ABF8/581P6Y/WxfCEgVpsGouWi0nu1yW+Grq+rhtCQLqLyyosuTYVDc2mEpUY0MDMnFVzI4Bq
	4oylfqjD8w1uXlmzjN6s2E9HvSzunf61y9Fr2k3bnDNt+8fU3EjfZOrwxzbYy8Anx7dkGE3LejC
	n8TJaxpqYPKQzh5XSanuttQeadFqQHRLncdLgKnm/c9cfONPz5Vp4o55sdwolw1NmhyKxWIhJCs
	4KpVBmfXUhUS3lJ7W/WMM2BjyK4IoyoJ9pockOusSUH77eVEa3cokq0QpfhOrxcX7HsbQUFavPI
	xL2zhI29RH8bFhjq5JHkvmBCuKpfOkd0SRrLUf2tmUBF1HZiNeRg/UdF76xcuQnop1yTtUQDFc8
	UAzAeknZPezR5x9Qzf9FDcPBevq0Cfm6czOekjb4TArV7z2LYSNp+S0KnEfFRK7cF9V7Ys7txkD
	oGKOXc+MXFjMZIPglgRlV8EBxkRU4yzjdX9JnxV1J04xOB/yoSGwRi/5ZV/9lcxoxuLlfMw7l5q
	y3AW3WMNSGBuj+wwHgcXTi5+046v8
X-Received: by 2002:a17:907:969f:b0:c56:9482:717a with SMTP id a640c23a62f3a-c56a375c9dfmr450300866b.40.1797605508445;
        Fri, 18 Dec 2026 06:51:48 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:48 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Subject: [PATCH 0/8] Fix pll_init() missing a runtime PM reference and 10nm
 patch porting
Date: Fri, 18 Dec 2026 15:51:46 +0100
Message-Id: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NwQ6CMBBEf4Xs2U1oEyrwK4ZDqausSQt2C8EQ/
 t0qHF9m3swGQpFJoC02iLSw8BgyqEsBbrDhScj3zKBLbZRWNaoyeJyGDz54JUGrquraEDW10ZC
 lKdI/yM6tO1jm/kUu/VbORqT3nJ/SUYPeCqEbvefUFoHWhOebgW7fv/Pa5lujAAAA
X-Change-ID: 20261218-10nm-phy-fixes-a15579ee9862
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=2288;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=sgcRImrnnpIYZ216O2ea+fapb/EfleDN96VErQFRS6o=;
 b=3RVfi71YeyhClVqDZQLRsaa6l9f6TiCkOvXFTYYmvQwj1ugcrzuZ9XAfUrUnJ/O+QiaCnlGzA
 tt79zn2I8rtDH3b8IPv1SIVodKcIhfm+r0PAnNiU7MC2BVadtd7NR4x
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Plenty of fixes have made their way into the 7nm PHY driver, but barely
any reached the 10nm PHY driver, which is very similar.

While the display on the Fairphone 4 (SM6350/SM7225) has been working,
there's always been some errors during probe, e.g.

[    0.667282] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* DSI PLL(0) lock failed, status=0x00000000
[    0.667626] msm_dsi_phy ae94400.phy: [drm:dsi_pll_10nm_vco_prepare] *ERROR* PLL(0) lock failed
[    0.667842] ------------[ cut here ]------------
[    0.667848] dsi0_phy_pll_out_dsiclk already disabled

[    0.943303] ------------[ cut here ]------------
[    0.943315] dsi0_pll_bit_clk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set

Port the various patches from the 7nm driver to 10nm, and as the last
piece (first patch), hold runtime PM reference during pll_init().

With all these patches in place, the dmesg is clean during boot, DSI PLL
lock succeeds immediately, no zero divisor warnings, and the screen is
working properly.

See also the following for a bit more context:
https://lore.kernel.org/linux-arm-msm/DLNL4OAG2D1L.2EI2N80LMZV8N@fairphone.com/

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
Luca Weiss (8):
      drm/msm/dsi/phy: Hold runtime PM reference during pll_init()
      drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG0 updated from driver side
      drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG1 against clock driver
      drm/msm/dsi_phy_10nm: Do not overwrite PHY_CMN_CLK_CFG1 when choosing bitclk source
      drm/msm/dsi_phy_10nm: Define PHY_CMN_CLK_CFG[01] bitfields and simplify saving
      drm/msm/dsi_phy_10nm: Define PHY_CMN_CTRL_0 bitfields
      drm/msm/dsi_phy_10nm: Fix reading zero as PLL rates when unprepared
      drm/msm/dsi_phy_10nm: power up the digital top before starting the PLL

 drivers/gpu/drm/msm/dsi/phy/dsi_phy.c              |   5 +
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c         | 138 +++++++++++++++++----
 .../gpu/drm/msm/registers/display/dsi_phy_10nm.xml |  21 +++-
 3 files changed, 135 insertions(+), 29 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20261218-10nm-phy-fixes-a15579ee9862

Best regards,
--  
Luca Weiss <luca.weiss@fairphone.com>

