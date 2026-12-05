Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796439325;
	b=u1akhwQXdeJUmakLE/QBqUuQyL1Wpemgp3+aN1130jFGYsdXCTpIGuROu4GSRJQDRjRg
	 cVyRpFI1SxW2Sq9PU1xGCnjDONCFPHq0FhOXSvY0P7SiOt/3L8cOsgziKKT1L553eNuNH
	 ogXkdUOZ6fOoUgmKHNkuMAzI0tlAtt1rfa2ZasE3ERTPfiBuJgAxC1PiP17GZwNYkneu0
	 BSSljcu2XL+nFRjGpAE4gdYYoNjw7H7kLqJSRKo4D30AlxDt4FxVdTtM9ZtHoGTIYvqsL
	 YjLVUaM0D2YKiX8FwyEXg4IoAiJYBYhEoZCsqN40TtcrfB0FQchfVSdIR8FeDobjJ4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439325;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rWHsGy9As0tUmLsRguIjm01tdieQboim7wr43mFp/NU=;
	b=TsbYiJ0eDPhvU+15RvhpzpE5PZ81T2Pj2BpBrtGr5JJWwOCiH5zNNvyycAZPaOaViZWE
	 njYQok5HAEDlgBW/3l9YRhyYnRySxFja0s3ajNH7an3uxTy9sFZFqOI7GqQHVEk4csZMs
	 B9jjsA0sANFG7TibopRqvT09fylwNlJlfoeiup3gWmyY+UQ8tuf9qSIubq2MUolx/RAYm
	 hDycQM9kjV+RI4S/KfB216ztCKWXWWT+G2M6UAPzPsPIp4kPNKdx4MzrVBdTpOZfcfu+r
	 Nqlq8ySW+jPaiAMY4+4U514bt0WArFGMCZFjTCkZ3RGyFWAdtPM+Jzl3PIeuQ3QpPVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqnyTAD+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F438606A335;
	Sat,  5 Dec 2026 02:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqnyTAD+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796439325;
	b=Bv6+6Af41LYtIrbsHX/ELEYspDPIKhYrsYa4+c6UfMnygkS76VkAI/Kci36V+RsTyQqb
	 rEjc6+MQjXW+36NWKlq/3BnC1Yp63eV0iFUeL+22yPraKTMdDEI6oKbpsn1Rt//9Sv7A4
	 mWNh8YZnqgPIVSpnec6L2WJr1EvvHIC0Lm3H/1Ppye9CrxUabO2CGsqOvFGlz+8BdOm5S
	 OUik2lzO+oZNCpZfJuL2BTKmKVIbM3fIYFChcaJjrOkDCFUjeHZIG4nh8WPy931jpkDgu
	 QbX91p0NDKiq2zV6Z3E9ZbGh5ZoJQBYOTYHp+ltHTsbQt6d9lNWziZbn//hfDHmB/3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796439325;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rWHsGy9As0tUmLsRguIjm01tdieQboim7wr43mFp/NU=;
	b=FzITKI04kXiUCES0pvdEGiUddWTSpkHe9dJFwL1RvoBLvqFAOvZ3Kp3kAW4o4KjQd0KR
	 XFMkLlyaXNoMjBRwIk0d7IcJstmZq0P3EDCI4ei2NXi3qcV/BjoderP2IrJgzgDtBaHfG
	 febnabuVI/4bXv90dlAiiiG+T0BBnQoyHZw2x4EIgkxwSniXOR1pG03fbc01IQWvPsKxf
	 QLsf/n6MgA6j4c/BvvVHsDUMrLONFZAJcJm4g4NYU+dqkuvk/4c1NnBnNcxD84ltcNeTg
	 QMvjaCdlrYhrC4XbO90ZhikqF539q78dp/94ffnWxlWJGCpblxZs1pstUbTDClDsfSQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 01A2C1F00A07;
	Sat,  5 Dec 2026 02:55:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796439324;
	bh=rWHsGy9As0tUmLsRguIjm01tdieQboim7wr43mFp/NU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=mqnyTAD+XjAh8ss8PnHyHOAOQcPXQbVkipI9bp2hnPdXyn0I9ZYp7+K1/7PstdWtt
	 eURYTfWpC1j1u6QO0YXX3CFuld3PcsQvkDQlLomfzqHgoJteCd1mlaBzn10XgsVArq
	 EYoMZoOTBKuf5pohoYVir1eRbtRqM1GSaGjUZtaBy05n0l0VOlX5Y1j1y+oBGBZWqb
	 6OhaDozzY+gLlv5tcObjfhGOpnYw/ln+h0Sf4bht/AMEYWgbU6CijvQu9VAlIWP+kN
	 5sU+XMnCXi9FzIk4cGSXAJlX1vRSl0TDH7W/tZAKdWSh5FvPLVcaqKBDZp9Cjx7gd/
	 fFzNDHRoTq5bQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 867F15015D;
	Sat,  5 Dec 2026 02:55:23 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: rva333@protonmail.com, amergnat@baylibre.com, me@adomerle.pw, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v7 3/3] soc: mediatek: mtk-pmic-pwrap: Add MT6789 support
Date: Sat, 05 Dec 2026 02:55:25 +0000
Message-Id: <20261205025522.1434-4-iasnezhkov@gmail.com>
In-Reply-To: <20261205025522.1434-1-iasnezhkov@gmail.com>
References: <20261205025522.1434-1-iasnezhkov@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796439322; l=3224;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=S01xo/U+apYUqPUkVyWviy5/p0nPf55n0WWey+i57qM=;
 b=lBiR/IuJ0/iOUdr0bAKVqq5SRN7kipHx5OPf3VxOP2yluxt5/bIniiP8bO7G6klcAs46i2ieR
 P2zBzcHVEr4ChRqrwOO00vn2foMQDlxdVfPH1a84+QInaI3pz79wDwx
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com

From: Arseniy Velikanov <me@adomerle.pw>

Add PMIC-Wrapper support for the MediaTek MT6789 (Helio G99/G99+/G100/
G200 and tablet/IoT variant MT8781) SoC.

MT6789 uses the PMIF-SPI arbiter interface with a register layout
similar to MT8195 (TIMER_EN at 0x3E4 and WACS2 software interface at
0x880..0x8A8), using PMIF bank 3 for its primary interrupt registers
(INT_EN at 0x450, INT_FLG at 0x458, INT_CLR at 0x45C, mask 0x180000,
matching PWRAP_INT1_* on MT8195 and PMIF_IRQ_*_3 in
drivers/spmi/spmi-mtk-pmif.c). Register offsets and wrapper parameters
were verified on MT6789 hardware (iKKO MindOne, MT6366 PMIC).

Signed-off-by: Arseniy Velikanov <me@adomerle.pw>
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Changes since v6:
- None.

Updated with an AI coding assistant.

 drivers/soc/mediatek/mtk-pmic-wrap.c | 29 ++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/soc/mediatek/mtk-pmic-wrap.c b/drivers/soc/mediatek/mtk-pmic-wrap.c
index bdc0f90..a395b96 100644
--- a/drivers/soc/mediatek/mtk-pmic-wrap.c
+++ b/drivers/soc/mediatek/mtk-pmic-wrap.c
@@ -640,6 +640,19 @@ static const int mt6779_regs[] = {
 	[PWRAP_WACS2_VLDCLR] =		0xC28,
 };
 
+static const int mt6789_regs[] = {
+	[PWRAP_INIT_DONE2] =		0x0,
+	[PWRAP_TIMER_EN] =		0x3E4,
+	[PWRAP_INT_EN] =		0x450,
+	[PWRAP_INT_FLG] =		0x458,
+	[PWRAP_INT_CLR] =		0x45C,
+	[PWRAP_WACS2_CMD] =		0x880,
+	[PWRAP_SWINF_2_WDATA_31_0] =	0x884,
+	[PWRAP_SWINF_2_RDATA_31_0] =	0x894,
+	[PWRAP_WACS2_VLDCLR] =		0x8A4,
+	[PWRAP_WACS2_RDATA] =		0x8A8,
+};
+
 static const int mt6795_regs[] = {
 	[PWRAP_MUX_SEL] =		0x0,
 	[PWRAP_WRAP_EN] =		0x4,
@@ -1317,6 +1330,7 @@ enum pwrap_type {
 	PWRAP_MT6572,
 	PWRAP_MT6765,
 	PWRAP_MT6779,
+	PWRAP_MT6789,
 	PWRAP_MT6795,
 	PWRAP_MT6797,
 	PWRAP_MT6873,
@@ -1859,6 +1873,7 @@ static int pwrap_init_cipher(struct pmic_wrapper *wrp)
 	case PWRAP_MT7622:
 		pwrap_writel(wrp, 0, PWRAP_CIPHER_EN);
 		break;
+	case PWRAP_MT6789:
 	case PWRAP_MT6873:
 	case PWRAP_MT8183:
 	case PWRAP_MT8195:
@@ -2327,6 +2342,19 @@ static const struct pmic_wrapper_type pwrap_mt6779 = {
 	.init_soc_specific = NULL,
 };
 
+static const struct pmic_wrapper_type pwrap_mt6789 = {
+	.regs = mt6789_regs,
+	.type = PWRAP_MT6789,
+	.arb_en_all = 0x777f,
+	.int_en_all = 0x180000,
+	.int1_en_all = 0,
+	.spi_w = PWRAP_MAN_CMD_SPI_WRITE,
+	.wdt_src = PWRAP_WDT_SRC_MASK_ALL,
+	.caps = PWRAP_CAP_ARB,
+	.init_reg_clock = pwrap_common_init_reg_clock,
+	.init_soc_specific = NULL,
+};
+
 static const struct pmic_wrapper_type pwrap_mt6795 = {
 	.regs = mt6795_regs,
 	.type = PWRAP_MT6795,
@@ -2474,6 +2502,7 @@ static const struct of_device_id of_pwrap_match_tbl[] = {
 	{ .compatible = "mediatek,mt6572-pwrap", .data = &pwrap_mt6572 },
 	{ .compatible = "mediatek,mt6765-pwrap", .data = &pwrap_mt6765 },
 	{ .compatible = "mediatek,mt6779-pwrap", .data = &pwrap_mt6779 },
+	{ .compatible = "mediatek,mt6789-pwrap", .data = &pwrap_mt6789 },
 	{ .compatible = "mediatek,mt6795-pwrap", .data = &pwrap_mt6795 },
 	{ .compatible = "mediatek,mt6797-pwrap", .data = &pwrap_mt6797 },
 	{ .compatible = "mediatek,mt6873-pwrap", .data = &pwrap_mt6873 },
-- 
2.54.0 (Apple Git-157)


