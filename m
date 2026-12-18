Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605511;
	b=nsPYgqysXYlldzU+tWYHduyuQabVe42NZUcfFai0YGX1NIX66pcXLmRfneWEoXu1Lz8u
	 tfmpQhGeioRwxE3oJaM29T0HXJdCY14q9Pe8eJSHR+kKCDcZXRQyvLdavhsm5LUSrKt/G
	 aeYem1mxXfJWJCwG+gJuenabvmFTpWhSNU1Q+raGU3+EelM+Vgv1Er94CpXovzLpv9gN2
	 RV5iGOx4E99OLN+rBq3Yh8ZCnKch3jSdTDrN/Y9/agAwevGI9xyEJE0KCYNmqdGWcTav9
	 hBjR1Fd340XkDUmA0SR1t3dFlb4uqaUGuBsAUJU6WJ5krW4gruXDwVSysXBD+b4GcoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605511;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=+l6MlRDRPL/3CPZeZJA7EKd9hjXfPCXVxUdRAkxsPPQ=;
	b=Yq2YWLEUr6dZg83PIp4wehoQ+UH/oRWwmG/UqJfYbAgx9e7oBLkN4gORa92eQjKlnpcN
	 drG3+J7GR86IuCCfa0YsNeYBK8BXJbvfQTqRZQ+/5QKqVPSDqiTpmkcr+7cr2RbnZg0Lt
	 o3IthDYMvQX/2rSmquDOZyaJe03I1JxKwpQa85i0M4MG7d+hcww1NgEB4KxEIgt9+f8se
	 29SJbPWqCqtdKCVA3EvCmNYIQebdPfBNC5NLs8trHXHbiR9exQs3d1V0hFXuaB14oKyeR
	 zvW1Uziydg0pLy7TW5U491j3zcOy5fcNIJzrG+RZOe8/m7K3vY5JWTiiDB52eHABQRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=EX+rFa3s;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 593BB606A332
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 14:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 593BB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=EX+rFa3s
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so2202854a12.1
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 06:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605510; x=1798210310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+l6MlRDRPL/3CPZeZJA7EKd9hjXfPCXVxUdRAkxsPPQ=;
        b=EX+rFa3sK7Ghn7GBN8yEipcM/I+FAXTgyvW0BxAnc7C0V0B4hSIsBJvDfYtwxrhuQx
         2Fr2lUXAnlOuomEsy+5jtYKMV4OSKbZVcslVeretLgJ07KHxZis+xzGlHrF3wzjnmNnJ
         vaWuu+NCPWf6DiyzBqPp8aU4xADPMObtwCiKmByy91ibF0SIfEAsMf7mNIuxU97BEFb9
         PpaQyVQB7hwucpwSJ6jEsijeRoE2KEW6cbvOW4d8FSW3jTJsiwNaVdIXyS40tt+Jxqco
         6qRggLHiIhGaEQLWBRYLVJzgsSbItNKHnstdD5k1hs09ESN7aUC/Sc+VyA7Xr8rOtoZa
         5cmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605510; x=1798210310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+l6MlRDRPL/3CPZeZJA7EKd9hjXfPCXVxUdRAkxsPPQ=;
        b=z1LPmkXE6AEd+B6onelSdCkPf4tN3McpQyeDlBMmTjDvePQbz0SzfACqw4d3Qrxe3l
         PNXl86KZX4WAaoFO/Is3we187Y2toJ0JwkTFDXYvdziG/0AQ+LN1rHjNX29L8ZQc5fKc
         S7m/Nsg5gmrDxRovTrTXTStMXRyoS0j7SLpBU+02tlU3A4yE3+D5ckRUVmki7qcqsB+c
         RXRUq6peLeVqNiC9g8/93P/Cz9n5AXYCEPioDw9IV+teuFUOP2SmZ5kMWJQGNvM4W+iZ
         1Ak+AhlJr26Irg7j8PjLcPz4y19mp0h/VV1bImOThXi+9c1O4RyaSGPvn63cT8WnMN5R
         mOPA==
X-Forwarded-Encrypted: i=1; AL+hErFOSHNVRwZkD6AO4nJnrsebqek/MSb3cqD9ih0Ko1wbc62HRmVFZ43ltdlv0zh/voYAIICTjb4qULd8WA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHli/ou8v04CjHJ4pioaeEi8pjQK5fbd99JJIEaZhQfBk+XjLET
	aonLnYoNdc0NNCly0tHmKauOZG0DFjVpDFkoXgD/hASuSXXiZVzsucC4ltVyjm/wjnw=
X-Gm-Gg: AZFdTZePPKvrs54qzKbhvnX7b7fRgaYKRGMs4Ki74sHEbOy8qqDnXUFi132pleOy/py
	BN181obNhyFKLCNo76qfJNNxflgSzrqA7DDZNY3jCE/1Ug43hP2kYJud6apPaamUvc3TGmmwrAw
	DP1MjG4+uKP9FNXzkE1C5JlpICqYG+87WoQ6xJV0ow6KJUzTc/beLwRlmuDMjp+jbEZ4y7cH2Ac
	QySpox4cdfnjBJ9XBqShYyPQ1vNFiEC+Y/04ejuQAEpyH+fcwYI3nZ2OvoiKJpIGBkPuBhKvbeQ
	LZYpJABqaeErvgKG6N/XCaDPA5hCoqwq+1nXSFl5uYGyxH5XqbPj2zAZBXM2InCSVx1MWhUB5Ek
	sQa46mWvl95JLgGgwRBQ+6Ps9H3PhQSEc1vBCKgOzZAY+nPFh1QmSeVubE9lPU7nz8hYTUZ9/sD
	W9PV3yQ0xb2t5kdA3/UhyJHcV25UEWf3toElKUmRCSeudXP5XRRe6cEcvigQU5km5E/d7Mqh9cq
	J+M+OrVw6JND3DXSo8/oiZnTMTkJx/ZqK+uooHBaq7Hj1oT9VR4Dr5zBU73Lz/ligJQV36VtkGG
	vBsvYkXpvr627PDQf5h9paWXLB5cF7Ln0J080DLvvVu7SQXuDXF1KgMdZS9lDnNHV2kSFDLA8tD
	l/49TtoZKZbkhykk5a9GsHWpn7uZa
X-Received: by 2002:a17:907:7b93:b0:c55:6192:70f4 with SMTP id a640c23a62f3a-c56a378c1e7mr439103066b.38.1797605509831;
        Fri, 18 Dec 2026 06:51:49 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:49 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:48 +0100
Subject: [PATCH 2/8] drm/msm/dsi_phy_10nm: Protect PHY_CMN_CLK_CFG0 updated
 from driver side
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
Message-Id: <20261218-10nm-phy-fixes-v1-2-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=3182;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=sHjIKg0O06ER5SlJ30IUEHgV9GESygjS4tTMrR7XPts=;
 b=jt5R9RVB4j6lBi4SssqlzEp6XRToeIn2eF29uHWX+IaFmS820KfKPn/Pa72Ys/AWVzGUcWgSO
 XmewT63N8CgBhMxRErov/ZPshSwf3keSBT4Chgr8LQrB0+Y2JydGgQy
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

PHY_CMN_CLK_CFG0 register is updated by the PHY driver and by two
divider clocks from Common Clock Framework:
devm_clk_hw_register_divider_parent_hw().  Concurrent access by the
clocks side is protected with spinlock, however driver's side in
restoring state is not.  Restoring state is called from
msm_dsi_phy_enable(), so there could be a path leading to concurrent and
conflicting updates with clock framework.

Add missing lock usage on the PHY driver side, encapsulated in its own
function so the code will be still readable.

While shuffling the code, define and use PHY_CMN_CLK_CFG0 bitfields to
make the code more readable and obvious.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c             | 14 ++++++++++++--
 drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml |  5 ++++-
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index 12dac309f3af..fa6e8ec90810 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -316,6 +316,15 @@ static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
 	ndelay(250);
 }
 
+static void dsi_pll_cmn_clk_cfg0_write(struct dsi_pll_10nm *pll, u32 val)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&pll->postdiv_lock, flags);
+	writel(val, pll->phy->base + REG_DSI_10nm_PHY_CMN_CLK_CFG0);
+	spin_unlock_irqrestore(&pll->postdiv_lock, flags);
+}
+
 static void dsi_pll_disable_global_clk(struct dsi_pll_10nm *pll)
 {
 	u32 data;
@@ -503,8 +512,9 @@ static int dsi_10nm_pll_restore_state(struct msm_dsi_phy *phy)
 	val |= cached->pll_out_div;
 	writel(val, pll_10nm->phy->pll_base + REG_DSI_10nm_PHY_PLL_PLL_OUTDIV_RATE);
 
-	writel(cached->bit_clk_div | (cached->pix_clk_div << 4),
-	       phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG0);
+	dsi_pll_cmn_clk_cfg0_write(pll_10nm,
+				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_3_0(cached->bit_clk_div) |
+				   DSI_10nm_PHY_CMN_CLK_CFG0_DIV_CTRL_7_4(cached->pix_clk_div));
 
 	val = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
 	val &= ~0x3;
diff --git a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
index 874c3db3e126..e13c2bf07a20 100644
--- a/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
+++ b/drivers/gpu/drm/msm/registers/display/dsi_phy_10nm.xml
@@ -9,7 +9,10 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	<reg32 offset="0x00004" name="REVISION_ID1"/>
 	<reg32 offset="0x00008" name="REVISION_ID2"/>
 	<reg32 offset="0x0000c" name="REVISION_ID3"/>
-	<reg32 offset="0x00010" name="CLK_CFG0"/>
+	<reg32 offset="0x00010" name="CLK_CFG0">
+		<bitfield name="DIV_CTRL_3_0" low="0" high="3" type="uint"/>
+		<bitfield name="DIV_CTRL_7_4" low="4" high="7" type="uint"/>
+	</reg32>
 	<reg32 offset="0x00014" name="CLK_CFG1"/>
 	<reg32 offset="0x00018" name="GLBL_CTRL"/>
 	<reg32 offset="0x0001c" name="RBUF_CTRL"/>

-- 
2.56.1

