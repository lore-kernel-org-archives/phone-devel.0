Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797454814;
	b=3Wco1rxUg2Ob659JWxrBnOWhJp4unbhtrkBVmbCvtttAyQAUSjy7z9adRhlWQNgj9/M0
	 H+vXD8S+5T+LsDUQdV1Am8XKupfbHIkwBUiVFPbCzmYz+ZrwTbmyD1nePvkER2lPqt266
	 c9PSln5NjBWfYpSesJ5v7nBR0H8++4x2KKYw7cwqP5xC2Zn5QW9GR7CW1GTL76pIN7yE9
	 5SGhpxtdNIzV1o8SHZXk+FNS8GaHkwYhpTaM5Ob94rj5byCYKH96ONgSmRFcPrq9wNCBY
	 CAyH0ILCaWJX8hO8N1yWDP2XL9ZlBBlb0s+3LllY4AZjMLOGL05u8oLdHMSqmwed8YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797454814;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U42klSGEeodD1o8d9UcFJF938aLTWdsYzUhp1iimajs=;
	b=p7sHInIGn8Diago0lwOAG06K2sgLcCJfFmMNspnAJCcjFeMJa6NUVRSg+APZbfnnAxjL
	 rGWwHgP+EHsWfaUgx3Q/x04mU/75LVd46OxbUMBFTZFPbs9FzNs9UVOvfhHVoeZyidobG
	 BD7W21GtafTtgCSXDoNGmbbqafYx07s18SbwSTs9rGWNf1lcLEFnSv+kLL8N014gODlZG
	 O4HgmhqFiJbPRcC4FwHhqqvIJEam1TJgFFb5tZgrCA/0ruWhfJmddUKRpaOEKriiApTsF
	 I6VC0OeA87PN2g8TzWO24XaG8YiPX94rnjHUguXwYIpqMMpJhVfAswLSRbnfJbe152Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIeY83aU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED54A606A321;
	Wed, 16 Dec 2026 21:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nIeY83aU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797454813;
	b=L3mZNG1ltWPpOOgXf6L6EMScosbD7ki1eaDf0eiOnOQ42RaXT7sdZHDDp/G0KkTs4ydj
	 xfuF21IFN8fMA6u6Lu/XHhxTMjDNQE3ycnolEiyChoQZONiJJUOrFdAiE48MnPk2WqTh2
	 y7C94kB001hWBy/aAgQl7fevXhPqeluzfSyNz0GQWlv5ptmsc1kfu2Lw1mb0CezKOHoJu
	 87Qh9Pwe/49RuZf5ELK2wgh/iCwMs+Eu4cBQhR7zgqIVhTHTP5tu152AscNkurgz19ufg
	 gocoF55nKnUSPhi9UsZ9r7DvQHq1zEE70NYIACbXJ6w/euOi116W0HU6Lzg9AZBiTDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797454813;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=U42klSGEeodD1o8d9UcFJF938aLTWdsYzUhp1iimajs=;
	b=qh1JxyGKMg6akjpdZKW9ETCPG0aVhZ3LxgjdZZbl1627X7TbH41PDmiXLNW/z52IyU5G
	 rgS2uVRgPPEp9Rq/u7RksvwbDJBZEzfQuxDOpuI+q6qXAHNIJzFGC4FQK8it6R0keSFhO
	 LPZ+Y3w2K92yPDxpoVAb0jy9ltSpp05FjRSGC/XbDs8aZ5sww31etniK0nA5fKumtbK4x
	 aewnhjohWnhM3HpPd0E0dLLLu2WGqmvs41kpiRuFYB5FwhvYeQwrL0Rou6L4krlIiajR+
	 JQfmsVqTpmzzHpnk9y1wKhLHyc5BrTi1l+VdvTK7qpg9l1WghvIVJl4utwV4JkXhOGQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A1FB1F01562;
	Wed, 16 Dec 2026 21:00:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797454813;
	bh=U42klSGEeodD1o8d9UcFJF938aLTWdsYzUhp1iimajs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nIeY83aUTCwDNPgKJ/TezgGz6myH0M8vIaUF0jYbXS/LRXVV9iCZWI7EdMHxKZqqR
	 sV7F9HOeqcjK275ubxaXnbNADYhZIz7hYz+WOeXL6DWz3zhEL1NTsnoz+saYCbxSMD
	 0BBwvRcyi1ow9R1OawAXFcT6s3lYOmv20iLHJhmaDQsFB6ykuLfXDdJNS6FxjysJss
	 afsXZgjf4WQ6uXEna15OSx87cjAnkp4mgg4Zt9sAx+dStUX8uKOeuS5Xt2LcQWHl5Y
	 KTSe2rsVD91CIiTzqyRhBddE3YL/+o/e9+AddykwB/12/v30vbGsw8TDQPsx2CvM6M
	 j2IXFWVjLfWgQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9EFC548ED;
	Wed, 16 Dec 2026 21:00:12 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Thu, 17 Dec 2026 02:30:10 +0530
Subject: [PATCH v3 01/16] ASoC: mediatek: mt8192: Skip audio pin states a
 board doesn't define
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
Message-Id: <20261217-aries-audio-v3-1-d756b6ec56c3@yahoo.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797454810; l=1672;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=LspvCp5f0vlDyVzuUg/RODAyTnQnNeT5mX6g3Ew6fCQ=;
 b=QCaOnSrJkCf5U7aRDTNOHmV4LDcoCflb8FvE6qiEjMufwzgl9cPnuKdQrN0kVVEHdTiE02Y0B
 LJWFjJbhYWUAgZ7BRRYwWg7lIMHoyaSIrqRkDP4DdbaUhUMbLso0qoS
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

mt8192_afe_gpio_select() returns -EIO for a pin state the board doesn't
define, and the ADDA DAI events now propagate that error. Only the
mt8192-mt6359 machine driver looks the per-function pin states up, so
on a board that sets the audio pins up once, with its default pinctrl
state, every ADDA playback and capture start fails:

  mt6983-sound sound: ASoC: PRE_PMU: ADDA Capture Enable event failed: -5

A state that isn't defined has nothing to switch: skip it, as the
events did before they checked the result. pinctrl_select_state()
failures are still returned.

Fixes: eed9414a1b07 ("ASoC: mediatek: mt8192: Propagate mt8192_afe_gpio_request() errors in ADDA DAI")
Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 sound/soc/mediatek/mt8192/mt8192-afe-gpio.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/sound/soc/mediatek/mt8192/mt8192-afe-gpio.c b/sound/soc/mediatek/mt8192/mt8192-afe-gpio.c
index d2e99c55b8c6..de23acd17316 100644
--- a/sound/soc/mediatek/mt8192/mt8192-afe-gpio.c
+++ b/sound/soc/mediatek/mt8192/mt8192-afe-gpio.c
@@ -111,10 +111,14 @@ static int mt8192_afe_gpio_select(struct device *dev,
 		return -EINVAL;
 	}
 
+	/*
+	 * Boards that set the audio pins up once, with a default pinctrl
+	 * state, have no per-function states: nothing to switch then.
+	 */
 	if (!aud_gpios[type].gpio_prepare) {
-		dev_warn(dev, "%s(), error, gpio type %d not prepared\n",
-			 __func__, type);
-		return -EIO;
+		dev_dbg(dev, "%s(), gpio type %d not defined, skipped\n",
+			__func__, type);
+		return 0;
 	}
 
 	ret = pinctrl_select_state(aud_pinctrl,

-- 
2.56.1


