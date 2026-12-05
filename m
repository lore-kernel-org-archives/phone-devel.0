Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796439324;
	b=fz0FHDL0OWA1u/gYC7K+Sqc8BaKAjC2EDYfibzsIpkEVkJW1AKKzbaCSSrvZWuSyLI1O
	 fGLMXjxNTOMdZ2T9EfabwN73bnoR0VnKMGWyswfB5OynQeIPC0cijnF87BCnpK1VmIt88
	 U/dA+nlRL6M/lMEGqDl+0AQh1+7Sn+II//vUVkpi+6qr4wYSUGvw9pLvlKjUFfkaKlW8p
	 f983Hloj1zuE4z+boVWw6JuCkE5UFKmogcQjg5fi8KvYwzQe6oANX0izd0fxNXXFYZXKE
	 Krr2oS/QTsXH51CFifpxpRZ4qn9aTktbMIfJkLL+0BiP/QaRLb4LexMLdYqwZWH+7QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439324;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pS3EvdYYUndTobu3WZ97qFkO4yv/2nKdHJkDikEssbg=;
	b=VKxmlPt4htOtEFf44o/yemdZ24ZICxaK5KE0cPWnWsbv8g5DWWqe8l5FFhqCR+30Dq1A
	 Ap4rKvmke718fFO2OT/22pTdDoAeomciKNcpbIDDsipA4CmeQqlWosQhW+LfIugLl0A/s
	 gPBpPRLZT3fyEWDWXPdoeugS6L6WFdSwkKtrtcwauyYtIFZNlHBKIlbraZ/8sd8E/EVhQ
	 z9YAp0qgtsWseWDh8WdZ2k2kunX5W7OmbW6L1PadHMtYAalYQsKA0XcpitcBZOhpKfcEG
	 Ccm+ZBNFI3F3tG+bGRw+E7p4Zug1T8wVEwIE7lABvSi5mrgAxITLj2PXJ5r1xSg6bxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHlHwwwZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E56606A322;
	Sat,  5 Dec 2026 02:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nHlHwwwZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796439324;
	b=cLa1jcFSiPNT7gM83hO3ILP7jk3cpVGqM0SlQsDZQHl4UbnQJ/nLfdRR+VJpg1pJ1qtW
	 WdEk5WwIiJscLz+e0jYVKhjpD8cqPhvV793HtqY27w2S6lDemvEBcsGHBvMLVaUn3sbJ0
	 VHk733dp7miEIpr0r62bAiB1eYU9ehfUB1Ff0hm+W3rIIWFpTRAI7PgOOEO+xUnEC+Iuv
	 oB2lNCHb5x9ra4aG781oJc8IIu7rCc6/PwYGUeWdR3yzrqicc51Ct/nhYifIh9EYq6kPd
	 nQMkxqdRIvfm2XzMmO5cxr+ERfzu0/DY4vTT7it5WVgGOskp30V0rVfT1OSVz+8XomQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796439324;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pS3EvdYYUndTobu3WZ97qFkO4yv/2nKdHJkDikEssbg=;
	b=aMZwDxDn1ft7ThONpLUKKZM+aDXbya4Ep0uZucpC6Q45LjojbTfiX3S2ESsV5FcEHjse
	 rXvAV/dPo7fWI7Rwk9ZgbvO0dUra1Ep6IXYNmRDoOF+ci9vKCI8rCJhftt6F3rSY9eixq
	 ITZp5CE9gIWBUvECAP8meV2w6pBvI9yavu5auiVHJukV8PiMBEAnhO5EF+liggBNBpsEO
	 b6OFFpgstjYFdUSG5YVFhlkl6RB9+PEPxoetwNRpApjtHAcsBsePVSJ2M13CgSAawS1Mz
	 1wbEpDIvQm4bYdxC7slFfZQe1iENAiewmP9hYtlovOXCqDDpkfb7nEUiyJtxXlgLtCw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A58231F00A10;
	Sat,  5 Dec 2026 02:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796439324;
	bh=pS3EvdYYUndTobu3WZ97qFkO4yv/2nKdHJkDikEssbg=;
	h=From:To:Cc:Subject:Date:Reply-To;
	b=nHlHwwwZP8rG8TZfHof5cl3N5ECcQ/98tvz9iI+GkSkgz+lekxjiFu2dIvh4MYOu/
	 qeudax1C/QakWymzfQ1KG87kep8rVNWlmkFgt+6B7696QOhg7azjBntE+X7Qn37hP6
	 ++eGBak3g+CAnYKTcWRK4vXnmmQR9oy+FvU9TEgLPeqtOD7MPKqV4zKpUEO/6mlUvi
	 Tqm0xFAsdrnCKLXCuwr65IP8moGuYzzQkWIfUR9rNcN9mYxHeLSgmGIfeaSbwHjV33
	 dTxwIZoegFhhDkG4xBSm/e77mbqSL9xEXDec3Ax/23hdrDXy6Gp6ybepE+5dWXMuIN
	 blRFnUcuEDeAA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0B24850155;
	Sat,  5 Dec 2026 02:55:23 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: rva333@protonmail.com, amergnat@baylibre.com, me@adomerle.pw, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v7 0/3] soc: mediatek: pwrap: Add MT6789 support
Date: Sat, 05 Dec 2026 02:55:22 +0000
Message-Id: <20261205025522.1434-1-iasnezhkov@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796439322; l=1483;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=ACeD5SWgyLj/KRPsTZx2H4mJmtkSXC5o4A4YCx6Y9/I=;
 b=/8ErLCpmuUIOUZkFXS3WwYm/YaqyG8Doiba5/C7dlAzz1jaQAA9lt+Qs16MQZTehGQg3t1eu3
 iuvjgCSpBcUCuTsvTh8S3Z5fE6pNo9yv3SDs+0/5gooWI1J2eEOU3SD
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com

This series continues the MediaTek MT6789 (Helio G99/G99+/G100/G200,
MT8781) PMIC wrapper support originally posted by Arseniy Velikanov
(on CC). Original authorship and Signed-off-by are preserved on patches
1 and 3.

Changes since v6:
- Patch 2/3: tightened the commit message to clarify that only
  PWRAP_WDT_SRC_EN was written unconditionally on arbiter SoCs, while
  PWRAP_WDT_SRC_EN_1 was already gated by PWRAP_CAP_WDT_SRC1 and is
  moved into the !PWRAP_CAP_ARB block for consistency (per Sashiko AI
  review).

Previous versions:
- v1: https://lore.kernel.org/linux-mediatek/20250715225746.1321-1-me@adomerle.pw/
- v3: https://lore.kernel.org/r/20261126031001.27288-1-iasnezhkov@gmail.com
- v4: https://lore.kernel.org/r/20261127030009.10572-1-iasnezhkov@gmail.com
- v5: https://lore.kernel.org/r/20261128043629.67417-1-iasnezhkov@gmail.com
- v6: https://lore.kernel.org/r/20261205014926.58916-1-iasnezhkov@gmail.com

The v3-v7 rebases and arbiter fix were prepared with an AI coding
assistant.

Arseniy Velikanov (2):
  dt-bindings: soc: mediatek: pwrap: Add compatible for MT6789
  soc: mediatek: mtk-pmic-pwrap: Add MT6789 support

Ilia Snezhkov (1):
  soc: mediatek: mtk-pmic-pwrap: Skip WDT source and init on arbiter
    SoCs

 .../bindings/soc/mediatek/mediatek,pwrap.yaml |  1 +
 drivers/soc/mediatek/mtk-pmic-wrap.c          | 50 +++++++++++++++----
 2 files changed, 42 insertions(+), 9 deletions(-)

-- 
2.54.0 (Apple Git-157)


