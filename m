Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150784;
	b=3dBV1FoeZpy+dFWf7pZV0FrYP/lX+6DFJrKQfw64CvfXX3nsWqKr9y1sVZ/gj90DxwD/
	 c1nAfVAXaYhGurdGSiHnbuzH/BR91X8EnT08qJ1gCcDik30qEZ/MNqxm8Gs8Xr8xhdiZl
	 5y80t91Gj0uUGPFesvmtlVPQFc2jBpFkBRE2g+V1aX/n6puQzjIvwfOmumvPRPiJAR/bQ
	 XVN0u5i3CSu9CavOUHXCio5uSitRWOEBAYlcs/8hBbpjIwwE3qSAJlKy/AO1Haw9GSL74
	 OilbPtWAO9YBX+wNCo6PT4oF2+mygJpxvvLG/CX4X/kM7CZTaRQPRWoNXkIlQfBbDbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150784;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GvLuOVP3kT63VVHc/4u7CCAM854yNxpfmkEyutBnW6E=;
	b=WbKMdOm2DFECDLlUXv1Pev5FW1KkRm9YyyaL9OOHkqrviFzq2oih6XZ9qec6eqgkyBLW
	 DuNzRm7n01a6MiG2imwKMNB08Or59jfPFd64P+qu2x+ogjV2EQYrpuwpmzBjZgGYQMAp9
	 PadUlBrdlwXPA+UD/rxG0BcTZkPoOuFrOViPMaTxV9AKzlYxNcZs+PVLUMDx8/yg7H31K
	 nK9P4zkTO+ZwT9CzIJ66rx1R3ONEi0FKwEqM+0uP6C9x0NiuuDA0MndQSdZuPvhyVNZr+
	 TfLBGcRLHrJ2BJxmChFiFgJFnh7lvcO+oVDfhqJ2EfGk5S+U1aZT+mPFwCkrhNQtLnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFoZLkZN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4E6606A6B1;
	Sun, 13 Dec 2026 08:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PFoZLkZN
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150784;
	b=zPVEyeV3fYUwd3YzuGRadOO8eUoX60vE/w+NjczmXtadyyANntZ+g77KagNc8bNi5/tA
	 QkEvkyr1OxrquPLsuRp7lVWJS/79h0DGkWyvVmKJ7SK3ditiJlDE7sQfIYyJAjLPfcDc5
	 ZFhP4PULWvpS7ywj6fY/vQkYOYCZnpY/cgwGj2mZ9foFMR2upQLIBrghuQhjyfLgJXVAG
	 OSWpjr/P2RDuR/GICZeWMLweL55kEafHA1KENXeisH3pMrZIWxiuFd3p5estcjdhTusHZ
	 /MO8Lkc4ue6H0A2Y3th5TZsg+RBaURcfFOl8Q1yxgvDJBIeZ9XCCnC6jX6yODekjHlQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150784;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GvLuOVP3kT63VVHc/4u7CCAM854yNxpfmkEyutBnW6E=;
	b=A5Fbty83HVeU3NFr8wFeTrsbaOmqvIGPUnnmVe/3p4E6hFAN+EHEpmgpZrlNTsav2s5k
	 AZN4AJeudzCTuI3gmJJclG2fboJPEISqflNL1hfttWtGMmjtH4oO68xy/Nyv0qJrzraKS
	 X+s7C+KKYLizdMhqM9PT2T1f3wXc9bW4vObxee63HIY6eIn428LoxJCHXbBycGCLotNRa
	 N9MHYwXdkThwjxc75GvUj0CAXTps3mwhoXh8ilCqlv5CsXJz+Gzx1rdvZRCnJ8/vwLKiE
	 DzvmAfKmIt2MuvBBcol41Ut0MdCI/BHAHzQB4DwFDFNhloDe/07DPUdiGCPVUOZgKTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EB1FD1F0157A;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150784;
	bh=GvLuOVP3kT63VVHc/4u7CCAM854yNxpfmkEyutBnW6E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=PFoZLkZNeoQSXJFTpwXC+mJzPNeQlsMdSzCgdvY6WDEQpCIQc/rwgrdu1tmnrW54K
	 lr+SjXpX3+ynNYFg40WB2GIfuRlyXsUKIDaKujYfHykXLkGN5pNOMzVYhcHEhVid33
	 Hs5jymIZ/oFYz51IEijgVM5zivy/oW+Ni5ui0UTPYNOr0pTafTxvwqYSwHCuncCNlk
	 xleVpOhk9eEj6vALg3O7S2fr9ApXOvlanLDFf1NgtC0aWEZ2a+cA6t21fcMfs1AYyb
	 qR3lrqNIjDlaiPafq9Zmy9/jSR1svNNH6Z3vEEImyUE9Yta9eyHTxR+mLOXnAPiyuo
	 FgL7y8Xfg8YSQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 79CE553294;
	Sun, 13 Dec 2026 08:33:03 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:04 +0530
Subject: [PATCH 3/4] mailbox: mtk-vcp-mailbox: Set the TX done poll period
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
Message-Id: <20261213-aries-vcp-mbox-fixes-v1-3-1718fed60012@yahoo.com>
References: <20261213-aries-vcp-mbox-fixes-v1-0-1718fed60012@yahoo.com>
In-Reply-To: <20261213-aries-vcp-mbox-fixes-v1-0-1718fed60012@yahoo.com>
To: Jassi Brar <jassisinghbrar@gmail.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jjian Zhou <jjian.zhou@mediatek.com>, Chen-Yu Tsai <wenst@chromium.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150781; l=941;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=VcKroptovzFmhuNK1RquRTOs36TZZkrrYVYGsn2PUBM=;
 b=BO2NA8bm1PFBkYWWkGPZ5+fqSOJ1OPucA3wGsCLh+hvqb9deTb576hroEAH+1d2CRI3LZzWLl
 /LxzC5yRwcdDFfTgDqv3p+oJHRXL2uJEXCGWEgYOcNZ9dkKzZX05hLi
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The controller polls for TX done, but leaves the poll period at 0: the
poll timer of the mailbox core then fires again with no delay, spinning
until the message is consumed. Poll every millisecond.

Fixes: b562abd95672 ("mailbox: mediatek: Add mtk-vcp-mailbox driver")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 drivers/mailbox/mtk-vcp-mailbox.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/mailbox/mtk-vcp-mailbox.c b/drivers/mailbox/mtk-vcp-mailbox.c
index e4f40c963384..8c04b36aba98 100644
--- a/drivers/mailbox/mtk-vcp-mailbox.c
+++ b/drivers/mailbox/mtk-vcp-mailbox.c
@@ -118,6 +118,7 @@ static int mtk_vcp_mbox_probe(struct platform_device *pdev)
 	mbox->ops = &mtk_vcp_mbox_chan_ops;
 	mbox->txdone_irq = false;
 	mbox->txdone_poll = true;
+	mbox->txpoll_period = 1;
 	mbox->of_xlate = mtk_vcp_mbox_xlate;
 	mbox->num_chans = 1;
 	mbox->chans = &priv->chans;

-- 
2.56.1


