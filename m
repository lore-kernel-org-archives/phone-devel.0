Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796435369;
	b=pBnIGkmne+0p+AJqizfYCVThsyRoV1bve8yBpq67RQ5OkhG5TAMrYYS3QqS1D0ASDtfW
	 an8OGS4K5h1RmEyMNR7nrsd0klJodFMVXidvfBUJCnvvxZUvPaxHjBZMa0mHsyfAw5l1t
	 4SmNoNQsOf4Gp3oAVJQLhXrC5BAcTH7VCGKyg1yfmLc2wPsHdW5wJmn6vPDNBl1GidnlR
	 ch7XEVsVBK7m5zKAGtzqDPYllegb0VPWpgwcbX3Ggew3hVfIpEEqxT4nLeYQ2u9vnr12W
	 LV5GJH9DIjT7i+RtyYkgu/xbgdonfRDTnbNGnxxRWAbLxJpDNGwQjhyyUkgwh+o43Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435369;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8NkWnVw9bHAWJ1iIvbcquSvZDjppD1qLPX+nFf2DUMg=;
	b=pZ1DlkXgXOOCZ1T7+Q2mBah9ut9wLgKlgf2fLnkgQBeUw02oTHYSad/e/k+x7uKXmU1A
	 MzBiXdL7ER0HNqKHTtSEnDBpjtoQVhY8L365TdIleDlqszKDV2oxjoO15bxGUUs4QcYXM
	 fWkQhjKKEi6DZJ/picVCqLS9AA6mS9xSNswJCLiLuXfYJxAxj3oYXcRDeS9W/EhUbvEGV
	 w0MSmh6H9LegX8AcHYQrw528j7/hqtg/Sbi0Wy+Zghw3EQyht1fLbob/IC/H8R/CuFR9b
	 aBnWydBZN56fhBkN7+36TSVHuIsW8uPEVGu9puXlBAiHVJGq8T/75wFeIOJVYDgvtJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DS2ev6vB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C86B606A332;
	Sat,  5 Dec 2026 01:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DS2ev6vB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796435369;
	b=WYc2G4yUMimQRvMQrYY4qNVqBfbpaBQUwGXNODAf/qXEfu8WldGkmKbGa0lxTOgHJv4N
	 I/VITQPp+4W0t8+oOXn2TwycXjY5jzwLPaJiqIupTv4hjrv1t4dFea38IngDFtxfT1YfS
	 DBsKTpalqeMV1HEQEXP/X5t9nSYy5rEei3jzbR3IAc/KVbULYqfrU+ALBu5Tb6ZQ3AKu/
	 INlQ+Oid/VOh3FVcFIiAQcsI8DVYeEy+xOKji2JXwCOLgGCyBywBYn3NXAoN4sKLzvqmC
	 m4CZphgY093lBCKSGiOdIRImv3cBcAFUy352BnxSQa/ZoSAymjZOhCnEaU7gNy/QbKQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796435369;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8NkWnVw9bHAWJ1iIvbcquSvZDjppD1qLPX+nFf2DUMg=;
	b=BiXagKPCxiZ8pfSIVU+MlcW8AASobpykYtf4OHN/PPNHuaAO6qVFFQSK0H6sMJkvtBiC
	 iOjdpSqlpnsa+sR3OAjj/tltAAsR+NuA9J9kQ/euCMVEcNvdDZjQbaCtR7X8mwYvIofPd
	 +JpMxO6pcWeP1DjhWrWiAAx5mQVHtCqSRIf7KEKE1Rq9nWi4gOrzJJNPo9MKiTCb1PCVW
	 25m5B+z1VC6SiVu7Tf050L8HWBQYkUBimYlpWVqWcnCD5sQR4XgEXZRiJ8O6o0T01wBS3
	 jJdh6ItW5N998Aa5hfMsVu5r0LQO1BMWs+6W9M21F/SKZ4QKqgxbv6AOk0dINeeuCzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4C94C1F00A07;
	Sat,  5 Dec 2026 01:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796435369;
	bh=8NkWnVw9bHAWJ1iIvbcquSvZDjppD1qLPX+nFf2DUMg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=DS2ev6vBIcE7DtRAomEGyIKpvLzNgjrFtwdF95B+JSNhOZetH2s8b6P6oyUPd6M65
	 NTlJfppp9KRIl9/oGiO+e3QtWwKow/l/SRfuiYb5gchrt0FOuVtHpYPiDv3yrW33EI
	 hzt+86VwcQs+8aTgTJWl2ofcgueAtZnoQ7mqT5T2XNvDNmB6LuiimBDBpzIqtWLxlC
	 2iEA0l28WnTVzzkIm/sUSnfUY9y1aq6X2dkyMymO6mNjBETYF5TcnfGu3TRHvv1FlA
	 WckS1LISCS/yOS9AjKQCgUUvYJs/bAKbYDU1cHzD3/r/zm1QnIevrLfmU0K4fPPGij
	 gcRulbMV3Lr0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D169C50129;
	Sat,  5 Dec 2026 01:49:27 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: rva333@protonmail.com, amergnat@baylibre.com, me@adomerle.pw, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v6 2/3] soc: mediatek: mtk-pmic-pwrap: Skip WDT source and
 init on arbiter SoCs
Date: Sat, 05 Dec 2026 01:49:28 +0000
Message-Id: <20261205014926.58916-3-iasnezhkov@gmail.com>
In-Reply-To: <20261205014926.58916-1-iasnezhkov@gmail.com>
References: <20261205014926.58916-1-iasnezhkov@gmail.com>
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
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796435366; l=3079;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=m0xuj9za68Br/7PCJVwUv+MuyKjVcTO9grIIogMp69M=;
 b=hznODdWAh8Pnva33NQVgp3Xj/zZYzepSOXW+k6qiQp2Kmo5DUjJ2+mPtVwDQR4LECPU+x/UiL
 ZsfYlczTeVXDfmmaVrp4zYSjFgwgIdoPryvGoGP5wuRY6dlQneLvVUg
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com
Content-Transfer-Encoding: 7bit

From: Ilia Snezhkov <iasnezhkov@gmail.com>

Commit 9d498d0b4043 ("soc: mediatek: pwrap: add arbiter capability")
added PWRAP_CAP_ARB for PMIF-SPI arbiter SoCs (MT6873, MT8195, and the
upcoming MT6789), where the bootloader already initializes the wrapper
and the watchdog registers (PWRAP_WDT_UNIT, PWRAP_WDT_SRC_EN, and
PWRAP_WDT_SRC_EN_1) are absent from the per-SoC register tables.

However, pwrap_probe() only guarded PWRAP_WDT_UNIT with
!HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB), leaving the writes to
PWRAP_WDT_SRC_EN and PWRAP_WDT_SRC_EN_1 unconditional. Because omitted
entries in static const int regs[] default to 0, those writes land at
offset 0x0 (PWRAP_INIT_DONE2) and overwrite it with wdt_src
(0xffffffff) on every probe. Similarly, falling into pwrap_init() on
PWRAP_CAP_ARB SoCs would write legacy non-arbiter registers whose
offsets also default to 0x0.

Extend the !HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB) guard in
pwrap_probe() to cover PWRAP_WDT_SRC_EN, PWRAP_WDT_SRC_EN_1, and the
cold pwrap_init() fallback.

Fixes: 9d498d0b4043 ("soc: mediatek: pwrap: add arbiter capability")
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Changes since v5:
- None.

Added in v3. Drafted with an AI coding assistant.

 drivers/soc/mediatek/mtk-pmic-wrap.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/soc/mediatek/mtk-pmic-wrap.c b/drivers/soc/mediatek/mtk-pmic-wrap.c
index 11f6f30..bdc0f90 100644
--- a/drivers/soc/mediatek/mtk-pmic-wrap.c
+++ b/drivers/soc/mediatek/mtk-pmic-wrap.c
@@ -2553,7 +2553,8 @@ static int pwrap_probe(struct platform_device *pdev)
 	 * The PMIC could already be initialized by the bootloader.
 	 * Skip initialization here in this case.
 	 */
-	if (!pwrap_readl(wrp, PWRAP_INIT_DONE2)) {
+	if (!HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB) &&
+	    !pwrap_readl(wrp, PWRAP_INIT_DONE2)) {
 		ret = pwrap_init(wrp);
 		if (ret)
 			return dev_err_probe(wrp->dev, ret, "init failed\n");
@@ -2571,16 +2572,18 @@ static int pwrap_probe(struct platform_device *pdev)
 				     "initialization isn't finished\n");
 
 	/* Initialize watchdog, may not be done by the bootloader */
-	if (!HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB))
+	if (!HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB)) {
 		pwrap_writel(wrp, 0xf, PWRAP_WDT_UNIT);
 
-	/*
-	 * Since STAUPD was not used on mt8173 platform,
-	 * so STAUPD of WDT_SRC which should be turned off
-	 */
-	pwrap_writel(wrp, wrp->master->wdt_src, PWRAP_WDT_SRC_EN);
-	if (HAS_CAP(wrp->master->caps, PWRAP_CAP_WDT_SRC1))
-		pwrap_writel(wrp, wrp->master->wdt_src, PWRAP_WDT_SRC_EN_1);
+		/*
+		 * Since STAUPD was not used on mt8173 platform,
+		 * so STAUPD of WDT_SRC which should be turned off
+		 */
+		pwrap_writel(wrp, wrp->master->wdt_src, PWRAP_WDT_SRC_EN);
+		if (HAS_CAP(wrp->master->caps, PWRAP_CAP_WDT_SRC1))
+			pwrap_writel(wrp, wrp->master->wdt_src,
+				     PWRAP_WDT_SRC_EN_1);
+	}
 
 	if (HAS_CAP(wrp->master->caps, PWRAP_CAP_ARB))
 		pwrap_writel(wrp, 0x3, PWRAP_TIMER_EN);
-- 
2.54.0 (Apple Git-157)


