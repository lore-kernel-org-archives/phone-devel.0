Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150832;
	b=TSDrMsCTCmjZEuUG54zUp81fphBYwtn5MlgYQK3MXwUBfpiDLRfYjbSflLAb4EvB0SGU
	 /D9pv8HkBQymaYGkFkm2TFVyvqu6AOeVfquvnTQRHC8qw9OxQVTI7n5QkH55s/RCV/M9n
	 fCxYBkLGvkKMdPXlIP72Gn/iJ5n8siOX/uvGMtARAJflicebAhhdErzKQn/oJsUrYKSFD
	 fHABRkoMBR49jg+vdHpgaa7HavndOzvTWCMbaoIoQ5QzjK2yoRMMDhlkK3ZA6icP9zki0
	 fMSW98210H0BavToMTbvz2kMVZ3pf8vW1ghePrkn192s4m29KoWQW8sOIAYGkhluqwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150832;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+7lg34K8KZwYyFLmFxEMtsx9lx+yBWe4St+cTcajqoQ=;
	b=2LonjqKkgLFnAG5yseKPC1BgsBIN7106z0GBNOA07UtbvXMgFVXt5qUuGWOaMDGBWLSA
	 0KZatyy7h7aySttMFsFGvuYipff87K/+rKQrQqT2g/amrhQucO37zDlB5JbNYggcbWiNp
	 WMIuwP6uY7ew//bGoio9f1vc3XROzl/VXap5flwSCVuhgTd6kooAnTrcnYLuYMCgvBxHp
	 7xkebNrKkne/+HP4n5hgkOevXWu5c9mEf5mdVwBss0yu6U17GKMFVLUVTAEJWtxKqFOww
	 PLok7vGR8nPVFNaKm9+A02aJL0+FJfOoApEGJp59zggaccoHmj06UpZ02PU04eRtUlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axjI42kp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 744306070BD1;
	Sun, 13 Dec 2026 08:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=axjI42kp
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150832;
	b=tGHk2olvYLNEOJj/NtZL8eRCBMzoKbqZaFQhIp4tvrb5OS1MXXZt2dnQEG/QgkwU2dgJ
	 FsR02tgaKkemcu354+IXC/rXc0i4BJdke6UJrsitwjY5nvJwV2ND+Zqydb11xBarC86ES
	 lsuw67ahvHl28q65ZWHI3BSp1wBYxYXwSzHjtjQwL6YcXDmu7vGhRupKtqwKgLNix46AV
	 RTgRGojwnlyCOR7s53oW/fQHAC/MRubwSycBCfmB9FvlOnqkSTSqSHgxvNTmsGpHDi9LX
	 JdWyfzJekZIKkEbsAKoVRjAJomyabjqv3HUo44SHesTlYQlX4vZYhu1ia/nyGigRpVQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150832;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+7lg34K8KZwYyFLmFxEMtsx9lx+yBWe4St+cTcajqoQ=;
	b=xRLh9awyGRFcgR4DZwTGbyOyj9+YPMSsidS3++8gZpkWo7cd0g4ug/3MxZREkmDDOdMw
	 zXOWTGA4LCPyUBdjYECESwPYAegIAZfrjrXWYiuYefaJvrFrskvAdlAAngt/VIg0F/Kke
	 8C9YWj2THk1lT7vrVTEz2fDGUUKlHYb3+KWHy4qQ8YOZnn5i70MpB0l6qWgYdv5AEtoQC
	 ArXlJsI/6FimiSAKpRM2RdnxkapmSBXXYlazp+D98zwyOKq8RPttWJRElI1DzrheVAv4K
	 XNPm4aUdY98VIX7VF/2NqHl9IZpK/mOIV7q5zkmVCeVPQyGZWyP8wjoo9cAcrf8SKMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 63CF21F01565;
	Sun, 13 Dec 2026 08:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150832;
	bh=+7lg34K8KZwYyFLmFxEMtsx9lx+yBWe4St+cTcajqoQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=axjI42kpJyPAzM5ysAprf1nWbxzRiKCX5SEqddxG1cGRLcYEAvJp1Zd8iU1RI/dFd
	 GbznAy4J3OeMEjO/54dgeju/BXmss7pDyXjyhPjUqC5rI5SzSF4RQ7qoCG/Gf3Zoo5
	 OFZnuvzbPhyHUxF/lJn28KQCiL4ADfNNvy1Clwo3MBluM0xETYDKCZN3pMFR63fsoE
	 eRJEsGnHJh8p0dT9XbM2t+KNonw8W0XukI3bQdrEl6HeXpqAOmCJG0vG7gA8bZzqjv
	 Fr0CZyu3WKgGcHKQLWq+oDZNcm8dxHyaDvzAqxMKXVL5cM7YddUv6mnl9cH24+PD9O
	 +t1IWh1Lr2Ygg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E56BF532FA;
	Sun, 13 Dec 2026 08:33:50 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:51 +0530
Subject: [PATCH 3/3] spmi: mtk-pmif: Add MT6983 support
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
Message-Id: <20261213-aries-spmi-v1-3-1a034162f18d@yahoo.com>
References: <20261213-aries-spmi-v1-0-1a034162f18d@yahoo.com>
In-Reply-To: <20261213-aries-spmi-v1-0-1a034162f18d@yahoo.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Hsin-Hsiung Wang <hsin-hsiung.wang@mediatek.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150829; l=1326;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=0RNf5p+og8BnxFITFNaRHqIeiBfg2fzsVUtBiMckJvE=;
 b=Bw95VRwhH9W5DN7obXGb2wqOiQPSjlthX31Tr3ixkOqJ9AnN2yYqjjA8CgphGmvJICNJbPK7Z
 uUGhCJ6hF2mC8Zl72mO+e2t3hLgmKvZ0XWYsmPizD4MvQJywkmWEw3S
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 SPMI controller uses the MT8195 register layout, with the
SoC channel 2 for the application processor like the MT6873. It is a
SPMI 2.0 controller with the Request Capable Slave interrupt, which the
PMICs on the bus (MT6363, MT6373 and MT6685) use for their interrupts.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/spmi/spmi-mtk-pmif.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/spmi/spmi-mtk-pmif.c b/drivers/spmi/spmi-mtk-pmif.c
index 067dd468f8b5..697f505aaead 100644
--- a/drivers/spmi/spmi-mtk-pmif.c
+++ b/drivers/spmi/spmi-mtk-pmif.c
@@ -640,6 +640,13 @@ static const struct pmif_data mt6873_pmif_arb = {
 	.soc_chan = 2,
 };
 
+static const struct pmif_data mt6983_pmif_arb = {
+	.regs = mt8195_regs,
+	.spmimst_regs = mt8195_spmi_regs,
+	.soc_chan = 2,
+	.spmi_ver = 2,
+};
+
 static const struct pmif_data mt8195_pmif_arb = {
 	.regs = mt8195_regs,
 	.spmimst_regs = mt8195_spmi_regs,
@@ -859,6 +866,9 @@ static const struct of_device_id mtk_spmi_match_table[] = {
 	{
 		.compatible = "mediatek,mt6873-spmi",
 		.data = &mt6873_pmif_arb,
+	}, {
+		.compatible = "mediatek,mt6983-spmi",
+		.data = &mt6983_pmif_arb,
 	}, {
 		.compatible = "mediatek,mt8195-spmi",
 		.data = &mt8195_pmif_arb,

-- 
2.56.1


