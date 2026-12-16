Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797454814;
	b=vQw2jSctyyIGoi5a8o9q8XFjDyIF6e7A22pxUdsnE/gVYcaiFPzGaZHBpKvzbmhQDpgE
	 PMA6JapJ+UCRwQeyyxmLoWhFyPRcV8PmDvV5YhCq4t+7CnqX1eEzVJ/jLBx5siWVp6czj
	 wcelYhFdmzwR65CwWlLRDUX5bcF9pBNEdqv/SB8Hi4EewvnqR+OSbu26khzOfNDHIHBMS
	 dhblg4REeR3oQg3KSOw4ObsVM25Cs/OtJS4wIF8KZGxwb1AvbvvLJ1HFdbZPnCJnNDFMB
	 TO3/xuAXeW3HAOa/mAyViN3qTLVN+VW6DG5rq6MXgDjKwGMKnBRlx0W1vXoEwfkwKfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454814;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w0xglgMuFdn1A+WE3opuZ+E8RsBXFS3HOAsXFSbnbVc=;
	b=NDXWFoGfZhlGMoLAGynG0wzKZqHFb3KLo8HaKWH9XmFJTUDbbLgz+QJzeT7geJiABQm2
	 hQ/WgBjFnzJ0gre/ZnfSs4sGfKqJZnmK8+fzibr5t1NgdRoMLY5i2FFmbuxw0Lsr9pTsv
	 BlIFfiepinmX4OBYvupA0/8UCNa7VTjaJzrWgeTtbFJCJjjNRjq5M/Ub9KaQglfc1OkeC
	 DUa6bynH4HNUYxZh7B3gfOK8UrRdGWaym3CmLJ4SkVQJDpHW7m+Y7mVmOAzsbJWVCMFjK
	 Z0EkPmmZ79ukwDtV2lWtJthqu2gdcBjIaDGhiwrfI6Qq3pKyylBlon5NJzrYMnLQS+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iptskA/X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68886606A33A;
	Wed, 16 Dec 2026 21:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iptskA/X
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797454814;
	b=npJGzUwQtEMt3nCe/5VaHyteTGq8iUi9GCArvyR+2XdWm2sxL69j03ZTH2PdZzUy5RDg
	 AEFthSMBK7xcUGbZ4JhFfNeYx5xq9L/S+JKWPR/gkGMAQUadOTAbBl0ZqP1e1bFWs+Jnq
	 oI7qJMgsacyduNUGY4sidCE6fKAphK113CUuuAMHE+1NFS1sj16x2JFXNamkn9/bJPcGE
	 dl9GwcoDNQxTR/eEOAjNiJHCGbbcRrAjLmHNwS/iF4yXlDvYjy9GHLl9a+SRjucAFjoAM
	 DfFAM9GiHyyBPGTNTnrQc2U5LTHQDdCNQp6gjzhYC1RgT5HdtBA5y053JusLweFKpUw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797454814;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w0xglgMuFdn1A+WE3opuZ+E8RsBXFS3HOAsXFSbnbVc=;
	b=gSFo8AcriuY4MI1JTjNwHqKWto1IHC70ElDETRl5k4OunAiXK9ghin1gABI09yfrnBiF
	 SAlNTHCBct/djSgch33w+vH4RmV1rpIkhO13JRhchPHxO5BSlZAEXLzSWgqf6nTyrJTrq
	 ROCsdZAfOCudgbPr4jh7MUcwYslo1QNg1mI5u98h0/cHCTHfM8I74iMg57I8r7dgajaFT
	 GpR0Fa50eoyjRF56/YwTGXbJuhDSUXWkJL4ct7/z762ydN6totes/ZdvjT19bb7Urgz7E
	 o01Wik1sKI+YbPiXKczg3kknH3e2NsT8cx3npYWUQy21VarjRX468qngnGrqVv0ixUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7A78B1F01565;
	Wed, 16 Dec 2026 21:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454814;
	bh=w0xglgMuFdn1A+WE3opuZ+E8RsBXFS3HOAsXFSbnbVc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=iptskA/XNh/6FQuOQCsIfWLSVueuXil7nkE+pdCzg3DRa9DuDr01zsLnZ4AjtP3+X
	 UxXR1Vtp8HWys52hyB7uXzsdUBIhbW/AVCJ7j/sTvxUs1OjT+RHcz1UmH6nbB4U6gd
	 ILFCccJ6p53oc27mLWpbdyKEOMwxEkrwV5SmEhnqYSWtNDtIJ3XDLPkawrCvMtn99n
	 N59TzmhGSzQAHhjyIp8LcF1VoiUiEwm0+bEL13tE71/S9ctFBjGuoI8qLDQOQI0bEO
	 6Rwcx8IjXqs3i2bD5ygbqemfLiKUGUgBnU++ZQ1MF5HOVAxrWC+OM9YNGbWhY2hw+Q
	 ULW74n4I6zW2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0588A548F7;
	Wed, 16 Dec 2026 21:00:13 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Thu, 17 Dec 2026 02:30:11 +0530
Subject: [PATCH v3 02/16] ASoC: mediatek: mt8192: Fix the AFE unbind and
 rebind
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
Message-Id: <20261217-aries-audio-v3-2-d756b6ec56c3@yahoo.com>
References: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
In-Reply-To: <20261217-aries-audio-v3-0-d756b6ec56c3@yahoo.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jiaxin Yu <jiaxin.yu@mediatek.com>, Shane Chien <shane.chien@mediatek.com>, 
 Chen-Yu Tsai <wenst@chromium.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, bui duc phuc <phucduc.bui@gmail.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>, Stephan Gerhold <stephan@gerhold.net>, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797454810; l=1821;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=HHSVX6jBJFj7Z8ZMcosQ9zd72Xf28vTa8H47rR/NHL0=;
 b=7zqA67ZgkvQyHL7titCXHAnsQRqgiN0ki52km4EcvBbuHpLXQHLbC+5l+Bxa+T3GYRyl0DszC
 o/RPXZ46Tn6CPoLhFr4XKghmwbGzMu1+niv7zeHRfT2F7kQgWgIAEpq
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The probe enables runtime PM with devm_pm_runtime_enable(), but the
remove callback still disables it as well. Runtime PM ends up disabled
twice, and the next probe of the device, after a module reload or an
unbind and bind through sysfs, fails:

  mt8192-audio ...: error -EACCES: failed to resume device

The remove callback also disables the AFE clocks after suspending the
device. The clocks are only enabled while the device is runtime active,
so this disables them once more than they were enabled:

  aud_afe already disabled
  WARNING: drivers/clk/clk.c:1258 at clk_core_disable+0xa4/0xc0

Suspend the device in the remove callback if it is active, and leave the
rest to the runtime PM core, like the MT8195 AFE driver does.

Fixes: 125ab5d588b0 ("ASoC: mediatek: mt8192: add platform driver")
Fixes: 7aaaa22de56c ("ASoC: mediatek: mt8192-afe-pcm: Convert to devm_pm_runtime_enable()")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/mt8192/mt8192-afe-pcm.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
index d8d75b0b8bdc..c3ff1567bcb6 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c
@@ -2306,14 +2306,8 @@ static int mt8192_afe_pcm_dev_probe(struct platform_device *pdev)
 
 static void mt8192_afe_pcm_dev_remove(struct platform_device *pdev)
 {
-	struct mtk_base_afe *afe = platform_get_drvdata(pdev);
-
-	pm_runtime_disable(&pdev->dev);
 	if (!pm_runtime_status_suspended(&pdev->dev))
 		mt8192_afe_runtime_suspend(&pdev->dev);
-
-	/* disable afe clock */
-	mt8192_afe_disable_clock(afe);
 }
 
 static const struct of_device_id mt8192_afe_pcm_dt_match[] = {

-- 
2.56.1


