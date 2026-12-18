Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605513;
	b=nr22t2QbSuJOiW1wGCPqNQENt2oX9LFLQGJh+0sL3Rv9HobukatWAJ5kgCZNQNGLfCNs
	 0HOUq9EcQwRtGpeOVCkIt6tp09liOzXAG1LseLmkxZRgEhkBbLA5jBNOfsgenYI5Pqf4O
	 l5uyYEwvhbZUeteSGAQlJSgzRaaV79FW5L7ldn/coi/e6Ddrvg+h6TX5EjyDNkCNvqEaE
	 fJLcZNEFB7IjCPPZPBvqEnoW1TGhkigWH3UNIe/2jjHIFnna1pncZ8F0SmhyVXirEB3tX
	 onmXPUZzIKc4UAojPkB5JjF+qrb8qkNfC222uEgYXNi52cJHtMM2yXYCE5by0nB0vLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605513;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=OtAJw73dQqeQwiqrt0vhs2r3+nYz4yBZbNBGWcUWq3Q=;
	b=wxQjlMlnoRpo7SwyQr2aDaaSMJ7zX4YzeqqNKRawB1YR7sVEgU8HxeUrUJjUwdxeuj+d
	 qM0DUjEwC31DhZEgNcKr2Iz/hW4fUNgBN7qvzb4q5l4dWJE55hhyojNuVKnB1I0mJaJlo
	 P53mRHs1bLuH0YJqihF/9kiaz2qns2C3FVlfGq4l+yBzqA6yY7O23hwLKHQzyCsAE2DK6
	 R/+dTMPCOLQLMKdwLPOuTl1GgmKsHQToVAs2XHe55eSvihKzy7u14J+qkWiWq8kUupKFr
	 7Dw0dYKxGJ8hFLsFYdXKlVHqFOXxSU8iRbXHv1ZbCUKuZvK5IrXIQZ+tPWp3z/Y2jjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=YlwI5Avk;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A66C5606A339
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 14:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A66C5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=YlwI5Avk
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c566eb60272so347630766b.1
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 06:51:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605511; x=1798210311; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OtAJw73dQqeQwiqrt0vhs2r3+nYz4yBZbNBGWcUWq3Q=;
        b=YlwI5Avk/VcHKFOGA3baErebjsIk5Hvh81vcjLl7JEoIGEIeAkB3x6O6oaNsUB0+3o
         TLi2pQHT+tAeuVFtkjh1RPpCyCur5IqIv30e5sbEjzLCHpMmxz2eUiVcCpbxytMfLpZs
         H8V/tGCujUk8uRb27CeBtdTgra+55M3reDT+ES+Xv4EfzTY7nNmsh6+1Z4tCHUf5k+sM
         Ddux/VFP6LXOc0aRcZOU75Nz6o7wdXlu4i6BKRHFVZYXBIsUm9H/4uuRsul3Act3GQHM
         yr+/BiZgtqY6jBfJq7F2Arq2dmq8M+L+f2pnERxD23MJ4QoKVZjySrG7AzJFrSeiJaVl
         z4/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605511; x=1798210311;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OtAJw73dQqeQwiqrt0vhs2r3+nYz4yBZbNBGWcUWq3Q=;
        b=Q4EDcN4RZR/wQzxLX7QWh+tx1uOrrVC+DaiuOiuBpciqh6CwqIRJfuQiEVt67yWfk9
         cFXuGHEcpv6UlXNlATQjfM0X2PC9FouNULrTKoSGDKfHeG4c8EqIdw8R+r0cUdkBJazy
         czRtaT8yV9HPNVsD+HTVxpnpIB5Cw0XQq9Ncsb2asCVktOB6f7L3OIgwv1kwRWrv5hJH
         2vN1SGBTPcdbr3DnU4OFhIpO13yT2ZqVnjIGQ/xUsbvJrjwJ0dtRui94EZ8Y/cp859G+
         dMOj4cjFW7ma8TMYA7rFVzoZXQhfwYdm7kWpkzp5Dx9N/0j32VOvYj7qkBzfhJzKJaRp
         wz7g==
X-Forwarded-Encrypted: i=1; AL+hErEGwPPVVTyLkyl4XMlphR7IRzjHAl3vZmNg5nCtrHaDbKgtgscemjVDka+besIrBfKrsF1TVsjD083ooA==@vger.kernel.org
X-Gm-Message-State: AB4q+uETyGRyWr7YOXKmMn2ppJzpCx/ooYa/GEaoeVrkOFYRgz3hVCk3
	cBTeXo6g49/upfhjZcmXrvwGEHI9kpZHwsu1wZAdTMTjEMzt3x4es/H9ABB4tMwwTjQ=
X-Gm-Gg: AZFdTZc4F8awQ6Svsep32/aRJ51/WALZ9X8pyJcBnTVD2HS8oW39rEltakFlBtV8KA4
	wy6df/mZj+XUzQovg70ln7C+gxmeD2rsZGZ/DujGsVmnAu9n/Phq3qL8BJUMDlpjvm4vSyAJQLt
	7ZAoczwb+Hu84g/LIw8Z8xO0Fed8SYIIfE6tUrmfDC+QLVUqWQdYg2FARdsSB8KI3sdRp2BxIyk
	vGviBmY3C582vQZyGc/cQVTz4YEUjCQCx3WLlgbiUxujV04RolvNEK9/ftkcWVtsfUIkQrKjtr1
	jwOCM6eN87mnPziuVS6RgIEEi1FJwhXMMnLB6rdDeiEVQvp9BnoMMFc414uPFya9IYjpKwCmnN+
	eGJeeHODdp2Jk/+vkldaegVYAsPKs1vG/vDMdHvpIOoEvXGHJOUw3XR8C767oBkapHlmG8Envwb
	yZNBgcsdHRHbrj3S4nAaGbxpdf03Q8RQlt7N8IEQCCtnXVGIcPTYETyytveqU3i3pRMuGSqFE2N
	mECuCjrBbPrBP7RN2TaZe9+eL2PYmJsfxRTzjqUT/emvmbEA03e0nkn6M77dHCb+DQ9CO31eADx
	SjGrRI8HE/+CVgGXePllTx8fMcNboXOK4WJo6/VLmpA1mLdmd2NxEnHfn1r7xnKdICmMR0p859Y
	Q8w2BdLT440Ynq0TvwozXGGQAW8XTJw==
X-Received: by 2002:a17:907:3e0b:b0:c55:699d:1b19 with SMTP id a640c23a62f3a-c56a35bd0c5mr441333066b.21.1797605511224;
        Fri, 18 Dec 2026 06:51:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:50 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:50 +0100
Subject: [PATCH 4/8] drm/msm/dsi_phy_10nm: Do not overwrite
 PHY_CMN_CLK_CFG1 when choosing bitclk source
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
Message-Id: <20261218-10nm-phy-fixes-v1-4-d1cf48dbd918@fairphone.com>
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
In-Reply-To: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=2358;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=zgXYRRlQmpHoNx6We8Mv9nTxHBTtGnPq71D725raGTE=;
 b=IJdCYyhy5qIEGs2J+zrRV5193KjiBsEoP9dYFiC8l9C8sJgYzY3/gvgWOF5REfWsCP89zqqaB
 7mWDDshEjK0AsKTKXgNvPlHGE6jfz//4F6Nx33PKA9Li0hj2cH5uEXj
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

PHY_CMN_CLK_CFG1 register has three fields being used in the driver: DSI
clock divider, source of bitclk and one for enabling the DSI PHY PLL
clock.

dsi_10nm_set_usecase() sets only the source of bitclk, so should leave
all other bits untouched.  Use newly introduced
dsi_pll_cmn_clk_cfg1_update() to update respective bits without
overwriting the rest.

While shuffling the code, define and use PHY_CMN_CLK_CFG1 bitfields to
make the code more readable and obvious.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c             | 4 ++--
 drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml | 1 +
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index fee2ea345e99..fad6a6e679b2 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -547,7 +547,6 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 static int dsi_10nm_set_usecase(struct msm_dsi_phy *phy)
 {
 	struct dsi_pll_10nm *pll_10nm = to_pll_10nm(phy->vco_hw);
-	void __iomem *base = phy->base;
 	u32 data = 0x0;	/* internal PLL */
 
 	DBG("DSI PLL%d", pll_10nm->phy->id);
@@ -566,7 +565,8 @@ static int dsi_10nm_set_usecase(struct msm_dsi_phy *phy)
 	}
 
 	/* set PLL src */
-	writel(data << 2, base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
+	dsi_pll_cmn_clk_cfg1_update(pll_10nm, DSI_10nm_PHY_CMN_CLK_CFG1_BITCLK_SEL__MASK,
+				    DSI_10nm_PHY_CMN_CLK_CFG1_BITCLK_SEL(data));
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index 82b2cc267a53..884172590ce3 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -15,6 +15,7 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	</reg32>
 	<reg32 offset="0x00014" name="CLK_CFG1">
 		<bitfield name="CLK_EN" pos="5" type="boolean"/>
+		<bitfield name="BITCLK_SEL" low="2" high="3" type="uint"/>
 	</reg32>
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>

-- 
2.56.1

