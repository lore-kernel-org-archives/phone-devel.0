Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605515;
	b=haX1evRjj2DqTMJUcj14AuV3a+snaJ7DBCtCVhF39rKpG70/OC/qe4x72kIN7SQaBiMP
	 kTqAWCJX6VT+cQk8sowpdQIltMysV4/Xi4FpheGRl9YH5fqojvb91ZfYNmP/2LBHJOrPw
	 /mAFpFLvfrFzJroYXbMhUejowgqKoHzbhCPkjEhckoY0mXLM5SkbE008ZRqjNJohN9Jyb
	 o3+7mwI1ONnNdF0a29IYxcpQ4XOY9oj2lzT5P43QQs83ekUcjoowf/V/rEulEQcivACqb
	 IVZUgCkIBiZWF75IzjIYUNhota6sz7DeczRL5aGTru19U6wG3hacM0hlNrVRaEQDh0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=JiejHtP7aKUJHHcfXInPuFrw1RjOKhwtFdpaK6CvTto=;
	b=QOiwByInbj3ey2F0MWiVYTBSB8/h9Ma6mVX2zivIxX6W1n5VLJ1jjssQ8bgE0MFTQ6K8
	 61etccK66Dx3L0MdlsQzVsYINQdtBNRNJRfcsP5sX3ZyM8Z39lQLPC9LxdoYhTwSobMbj
	 Uwe2BmNUJHWUaPuAvbQNFqOsIZef7QUXiLt84fPHN+lCVVIoGdJhxFoy5DyXOF0E3AmqC
	 TQvYcJSmjvGas7GSAFnebpBoYsCMbCe/WiXdCm1x+ZlJ0vL1Hg4qXBlO2mj4QLMWgsblO
	 oKXi7uZ637VAkQ2RuS2c70STDAATVpsB5jkemLzk4RyKluWsN5j4a/q5SSQ4NZz0SLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=UsQzugPC;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB69606A33E
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 14:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCB69606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=UsQzugPC
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c530a7692bcso295355866b.2
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 06:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797605513; x=1798210313; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JiejHtP7aKUJHHcfXInPuFrw1RjOKhwtFdpaK6CvTto=;
        b=UsQzugPC3fgaWObKf3QRpzLNZy6339tqj3O4HZJg9odGn7nlhHzWjZDYu/boy9xnhF
         S91J2mwZbuzxxgKgdBrgRxGTpH08XuspDTPDxcMCM2GNQu3wjW0bUIVMS3NBRzscBCGj
         xLzHZXmY9eX53ogAbISy/dWxcFtFLeBoQ1kB14WyW6uNvfgEenjL2M3nv/wLTunxcI4n
         fEE+4p+X8tq9kDk9+rNA0pbPwDydrBwCPs3acYPs0qlhJ/Y3+Ot5WZNOKsMa/bdEPeKe
         7VH6T1VPINV86+wws8QlHYDF1L8vuQekM+lk5d+N17ibwP3FX9QiT1D+x+YVl1FqJglW
         d9LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605513; x=1798210313;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JiejHtP7aKUJHHcfXInPuFrw1RjOKhwtFdpaK6CvTto=;
        b=lAaB9Wetms5hwQ2ZvQGe5TfCw6Y4v/OnPHW/BHcR8pA7hrdbOdUqJSQ7dDWD/C7xlv
         X28nedP3JI8tIbMXYTakzCaEqYke3YYxAylm4JPxWc1OjudwQrwZjSWfQ+bbOGqtSrRQ
         Y/EUA7uuskrPjNXapfdwj1/FeBA2qk8zYU1Wv21VCa2MkecifjpsJUqOiAVDIgcGNU9z
         mGe8GhM50PtmLeS9yUAwGbApTorI37f6sXZIsozm9C0bnf6Eehk0f8rpPQleJ6E3pQjc
         oQxAGr5thMatmnCLICDwNngXZIk/zmOczRP6ufg/21EyREW7aTKc+Bm+m3MtlsJxeVX6
         yWUw==
X-Forwarded-Encrypted: i=1; AL+hErFfyrs+ax6LwwmWwk9nPcsiaib32Ze8lc9stRj8g8HVCqq/JRzoGw2piTKNtg0k/SbDV7nmEILwA4fS2g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6EM3BbH/Pv73haErEdcFCUzIRRIrDvbBjTnDF4rgWvIt83vRf
	r+Y5bGeo+NgzO/DDDlJQQ9nh5oTpSb7MbA7syrdI0uHXS6Zv1XMrVk4x5QD20XJiQFc=
X-Gm-Gg: AZFdTZfEpoDw7r1HezLlaylaP6qRElTgnt0M3J0siQCstb7i/ljNxyj81PCtqa6eXuH
	lcA7fnaoL0YW8ev8YO9sKVrjZB4oJgmQwPyw8iD1dB8XP/1sz3y7SvLopUa8VdkY6Ir3Ir4PHmx
	uCZ31hunaf4V9DxRRWuEmNtR47IExx5vovuqqIBjZWShyqQsUt0ZmxnxsbmFk9Pfc+flTbGfH2S
	HHGKGxXbx60d9lfOMLuGjdcHh/O+mgO303G7+vzrr8vL309oVdp6xlIm1WNwdXmomnPaUuv7p16
	UF2ZE0O9FWoI5hnzRW38OeLKEnEH2R4Zr6OPxskaqbMLqQAyqzBt/i+dwaP8RGAAimZB6OSHQ26
	lhqOmHex44KmRMZyGR+jzrxw0P6vm9RH+k/rV6n2zI9PeJ2QN6o1pmR+a9M6UfVWC7pleg+pmen
	b/9DR5LQNYSMSRa3VJore178bHh8R4uTnqXVMQWDERE2GJ1yW2bH8mt3W3I+VEyB9Qgh5jjfP9O
	TpQ/oLINtJaqEQQdLgYrFanEX/FK1MCjox/U16slUQUQ26GKkBCAdYj0Zp57/a7cUJFsHhlswL1
	br5bzZteX73ysuJg5Zu3EHWgqHuQ8ooouzlSUIg2Y03lC5/dZ/FC29fYuqRijsQs3ZZUW4Dw6dY
	FOQximSliJzelKPdW0FD2YjYWxdQKJw==
X-Received: by 2002:a17:907:c23:b0:c59:90be:188d with SMTP id a640c23a62f3a-c5990be21cdmr16335766b.3.1797605513315;
        Fri, 18 Dec 2026 06:51:53 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef4e77sm267801966b.72.2026.12.18.06.51.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:51:53 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 15:51:53 +0100
Subject: [PATCH 7/8] drm/msm/dsi_phy_10nm: Fix reading zero as PLL rates
 when unprepared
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
Message-Id: <20261218-10nm-phy-fixes-v1-7-d1cf48dbd918@fairphone.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797605507; l=7856;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=7WFTJGvMsrURcIoYLlYgedCCTjw+3uedFZVG5wq/Y0E=;
 b=ZH9g4JoHku6UaCAI9Wa9TTpDd/mD5ZVxI7czKCYQ0tcoNR5Cf7RLg702yjG/ausFzWUgR6tSb
 24+DErhkmmgAWJ5BBy44+gIZCOeUG9efvJ651FH5XF1Oi748DLgiFi5
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Hardware Programming Guide for DSI PHY says that PLL_SHUTDOWNB and
DIGTOP_PWRDN_B have to be asserted for any PLL register access.
Whenever dsi_pll_10nm_vco_recalc_rate() or dsi_pll_10nm_vco_set_rate()
were called on unprepared PLL, driver read values of zero leading to all
sort of further troubles, like failing to set pixel and byte clock
rates.

Asserting the PLL shutdown bit is done by dsi_pll_enable_pll_bias() (and
corresponding dsi_pll_disable_pll_bias()) which are called through the
code, including from PLL .prepare() and .unprepare() callbacks.

The .set_rate() and .recalc_rate() can be called almost anytime from
external users including times when PLL is or is not prepared, thus
driver should not interfere with the prepare status.

Implement simple reference counting for the PLL bias, so
set_rate/recalc_rate will not change the status of prepared PLL.

And program PLL_SYSTEM_MUXES on the first PHY enable then as well.

Inspired by a change for dsi_phy_7nm by Krzysztof Kozlowski, with Xu
Qianhui's "program PLL_SYSTEM_MUXES on the first PHY enable" squashed
in.

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c | 54 ++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
index d82da58bb644..686f3a02199f 100644
--- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
+++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy_10nm.c
@@ -81,6 +81,13 @@ struct dsi_pll_10nm {
 	/* protects REG_DSI_10nm_PHY_CMN_CLK_CFG1 register */
 	spinlock_t pclk_mux_lock;
 
+	/*
+	 * protects REG_DSI_10nm_PHY_CMN_CTRL_0 register and pll_enable_cnt
+	 * member
+	 */
+	spinlock_t pll_enable_lock;
+	int pll_enable_cnt;
+
 	struct pll_10nm_cached_state cached_state;
 
 	struct dsi_pll_10nm *slave;
@@ -106,6 +113,9 @@ struct dsi_phy_10nm_tuning_cfg {
  */
 static struct dsi_pll_10nm *pll_10nm_list[DSI_MAX];
 
+static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll);
+static void dsi_pll_disable_pll_bias(struct dsi_pll_10nm *pll);
+
 static void dsi_pll_setup_config(struct dsi_pll_config *config)
 {
 	config->ssc_freq = 31500;
@@ -258,6 +268,7 @@ static int dsi_pll_10nm_vco_set_rate(struct clk_hw *hw, unsigned long rate,
 	struct dsi_pll_10nm *pll_10nm = to_pll_10nm(hw);
 	struct dsi_pll_config config;
 
+	dsi_pll_enable_pll_bias(pll_10nm);
 	DBG("DSI PLL%d rate=%lu, parent's=%lu", pll_10nm->phy->id, rate,
 	    parent_rate);
 
@@ -275,6 +286,7 @@ static int dsi_pll_10nm_vco_set_rate(struct clk_hw *hw, unsigned long rate,
 
 	dsi_pll_ssc_commit(pll_10nm, &config);
 
+	dsi_pll_disable_pll_bias(pll_10nm);
 	/* flush, ensure all register writes are done*/
 	wmb();
 
@@ -304,25 +316,48 @@ static int dsi_pll_10nm_lock_status(struct dsi_pll_10nm *pll)
 
 static void dsi_pll_disable_pll_bias(struct dsi_pll_10nm *pll)
 {
+	unsigned long flags;
 	u32 data;
 
+	spin_lock_irqsave(&pll->pll_enable_lock, flags);
+	--pll->pll_enable_cnt;
+	if (pll->pll_enable_cnt < 0) {
+		spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
+		DRM_DEV_ERROR_RATELIMITED(&pll->phy->pdev->dev,
+					  "bug: imbalance in disabling PLL bias\n");
+		return;
+	} else if (pll->pll_enable_cnt > 0) {
+		spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
+		return;
+	} /* else: == 0 */
+
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	data &= ~DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 
 	writel(0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
 	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
 	ndelay(250);
 }
 
 static void dsi_pll_enable_pll_bias(struct dsi_pll_10nm *pll)
 {
+	unsigned long flags;
 	u32 data;
 
+	spin_lock_irqsave(&pll->pll_enable_lock, flags);
+	if (pll->pll_enable_cnt++) {
+		spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
+		WARN_ON(pll->pll_enable_cnt == INT_MAX);
+		return;
+	}
+
 	data = readl(pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	data |= DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 	writel(data, pll->phy->base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 
 	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
+	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
 	ndelay(250);
 }
 
@@ -447,6 +482,7 @@ static unsigned long dsi_pll_10nm_vco_recalc_rate(struct clk_hw *hw,
 	u32 dec;
 	u64 pll_freq, tmp64;
 
+	dsi_pll_enable_pll_bias(pll_10nm);
 	dec = readl(base + REG_DSI_10nm_PHY_PLL_DECIMAL_DIV_START_1);
 	dec &= 0xff;
 
@@ -471,6 +507,8 @@ static unsigned long dsi_pll_10nm_vco_recalc_rate(struct clk_hw *hw,
 	DBG("DSI PLL%d returning vco rate = %lu, dec = %x, frac = %x",
 	    pll_10nm->phy->id, (unsigned long)vco_rate, dec, frac);
 
+	dsi_pll_disable_pll_bias(pll_10nm);
+
 	return (unsigned long)vco_rate;
 }
 
@@ -504,6 +542,7 @@ static void dsi_10nm_pll_save_state(struct msm_dsi_phy *phy)
 	void __iomem *phy_base = pll_10nm->phy->base;
 	u32 cmn_clk_cfg0, cmn_clk_cfg1;
 
+	dsi_pll_enable_pll_bias(pll_10nm);
 	cached->pll_out_div = readl(pll_10nm->phy->pll_base +
 			REG_DSI_10nm_PHY_PLL_PLL_OUTDIV_RATE);
 	cached->pll_out_div &= 0x3;
@@ -515,6 +554,7 @@ static void dsi_10nm_pll_save_state(struct msm_dsi_phy *phy)
 	cmn_clk_cfg1 = readl(phy_base + REG_DSI_10nm_PHY_CMN_CLK_CFG1);
 	cached->pll_mux = FIELD_GET(DSI_10nm_PHY_CMN_CLK_CFG1_DSICLK_SEL__MASK, cmn_clk_cfg1);
 
+	dsi_pll_disable_pll_bias(pll_10nm);
 	DBG("DSI PLL%d outdiv %x bit_clk_div %x pix_clk_div %x pll_mux %x",
 	    pll_10nm->phy->id, cached->pll_out_div, cached->bit_clk_div,
 	    cached->pix_clk_div, cached->pll_mux);
@@ -717,8 +757,10 @@ static int dsi_pll_10nm_init(struct msm_dsi_phy *phy)
 
 	spin_lock_init(&pll_10nm->postdiv_lock);
 	spin_lock_init(&pll_10nm->pclk_mux_lock);
+	spin_lock_init(&pll_10nm->pll_enable_lock);
 
 	pll_10nm->phy = phy;
+	phy->pll_data = pll_10nm;
 
 	ret = pll_10nm_register(pll_10nm, phy->provided_clocks->hws);
 	if (ret) {
@@ -824,7 +866,9 @@ static int dsi_10nm_phy_enable(struct msm_dsi_phy *phy,
 	u32 const delay_us = 5;
 	u32 const timeout_us = 1000;
 	struct msm_dsi_dphy_timing *timing = &phy->timing;
+	struct dsi_pll_10nm *pll = phy->pll_data;
 	void __iomem *base = phy->base;
+	unsigned long flags;
 	struct dsi_phy_10nm_tuning_cfg *tuning_cfg = phy->tuning_cfg;
 	u32 data;
 
@@ -848,10 +892,14 @@ static int dsi_10nm_phy_enable(struct msm_dsi_phy *phy,
 		return -EINVAL;
 	}
 
+	spin_lock_irqsave(&pll->pll_enable_lock, flags);
+	pll->pll_enable_cnt = 1;
 	/* de-assert digital and pll power down */
 	data = DSI_10nm_PHY_CMN_CTRL_0_DIGTOP_PWRDN_B |
 	       DSI_10nm_PHY_CMN_CTRL_0_PLL_SHUTDOWNB;
 	writel(data, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	writel(0xc0, pll->phy->pll_base + REG_DSI_10nm_PHY_PLL_SYSTEM_MUXES);
+	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
 
 	/* Assert PLL core reset */
 	writel(0x00, base + REG_DSI_10nm_PHY_CMN_PLL_CNTRL);
@@ -914,7 +962,9 @@ static int dsi_10nm_phy_enable(struct msm_dsi_phy *phy,
 
 static void dsi_10nm_phy_disable(struct msm_dsi_phy *phy)
 {
+	struct dsi_pll_10nm *pll = phy->pll_data;
 	void __iomem *base = phy->base;
+	unsigned long flags;
 	u32 data;
 
 	DBG("");
@@ -930,8 +980,12 @@ static void dsi_10nm_phy_disable(struct msm_dsi_phy *phy)
 	writel(data, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
 	writel(0, base + REG_DSI_10nm_PHY_CMN_LANE_CTRL0);
 
+	spin_lock_irqsave(&pll->pll_enable_lock, flags);
+	pll->pll_enable_cnt = 0;
 	/* Turn off all PHY blocks */
 	writel(0x00, base + REG_DSI_10nm_PHY_CMN_CTRL_0);
+	spin_unlock_irqrestore(&pll->pll_enable_lock, flags);
+
 	/* make sure phy is turned off */
 	wmb();
 

-- 
2.56.1

