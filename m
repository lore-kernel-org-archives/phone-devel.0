Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150792;
	b=ePPPG4b2uWmVueDOtvLGkHJqe1+nIYYn1x+6+J+jtmWBZgFkZ4fENy/RBXBm2eP7x29a
	 mVMhO0C6fMCazaEUPxfRGzhQK7hiFgCJA+AvUo3RmSiNEnmC03Z97+86eWfQt479KHBZJ
	 Fkw+aJubegXNzkoDqQBuUYQ+p7SpNp/fTinYmzU/oxWbXcZ+AT/vXjC8+5AaYXM7L2iVR
	 8/W7p1wzaAQNQKIaYzeJjU3zebUZfv8oUZOHkeBGCsn0vfq1vJUo/Bkrod6XuxpfQbDK1
	 XPrwikMLDv1rUMT5VN2MAjzjZPwZ/YGLHNW3QUI4J9FfS8ubMsx4bw0LZ/398ARlh3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150792;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=IOgU2mGFqaHR0om41d+TxQ7qLP46F0E/0cC+BkkkU10=;
	b=SsegrQNdwjD0LJHfr5lso67o+RAB2FMKKC06+YZuGajwR8shxDN1YmR+GpwENHejam4F
	 TTkl4eMA/uFSUg8aJLiukTuO8MEliq99BcgIEn0A8E4uJSa46t6z5wc7dR/qaULEsbVQz
	 EZekXXgB5MX4soQWQ0OKpSujDoE9yz0i2/2Al6EcndCTvd4XYSrKfcZT8jKBZ0MrbC/Yf
	 g+y9QC1CfskvVfxMGR5Y6GfkMt+NPToJv0lxV/O7huKu0uK6I7zvlwrZB4z+0K/CvDhWf
	 gWI/qpZGMtHTKgMeU/BG1IJc9Wvofox9BCUOWU/WW98VcLyp9Ah43qa/6SMothZFKBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzbcGQSJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64BD4606A684;
	Sun, 13 Dec 2026 08:33:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bzbcGQSJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150792;
	b=02nZH3IzPlulug0VCk7Uw2Gw3D1/l7dCYPCgUPYt9S+0LeHx3WD0lD3AgPMuN4VA+hoN
	 6b31iOrW7rLqk/zIzKJ75Ttxl6WVIBxQD4fzdJXt3mwmkWgvmROyvvaUQ1ZqTLdeMwndo
	 YdBvdSD1HgieUHiqSuFy+rTGqAn/GRKn8sNtPX68Qrb+w0j3A2qGmrlnPadi3eXX9jThA
	 8IptBmHw55InwqUWueTFBiIOwZYwkaQyH90NG+cbeF3wuZAcqREWASK09nO5fgYWvlN9b
	 /MKa8K7ZPcWUL1pKOR0oqHUqwv5o20knqt3MCX5L90kO7wJNUMFi5fhyeI9bNtaAI7A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150792;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=IOgU2mGFqaHR0om41d+TxQ7qLP46F0E/0cC+BkkkU10=;
	b=WKih2mfQQKj1XncnTGey9efV9l5GywZFFNffVbHy7KT76JEOJ3FSZzWdO/ttKxk5yULD
	 i3bbkayhN+VzWIF7Rambj+30ez66RzQeGtIs0E5+z4fFBFEhqQZEEZfW+Frjr9derBj0P
	 SPV+WyjN5c2JjeYFV3bZdzRgr+4a8BF/8Pcac/a3kxliFMOpg3p4jVx6kqt5FkUrJVWcb
	 QVIJp1tYOAREoXMtwhcSqVe5C9TIlbTO3yR7Z+BRMPUOOONTAq+SB1m/nD+trWqSWEqWo
	 7OMfMOeuSaIXTZHQoRp5Pu1sgc5KXPxewrUBpdY9YlshPWGcbTyFxG4HV0/7gDo9U+A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E635B1F01573;
	Sun, 13 Dec 2026 08:33:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150792;
	bh=IOgU2mGFqaHR0om41d+TxQ7qLP46F0E/0cC+BkkkU10=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bzbcGQSJ2igwiI4ItGZkSkyW1P/ObUMHFQ9kHdT80AxTqsh6odZx7T+UR0Sq/6B3v
	 p8XBue3uUi0d1lemKM21kaqUEPdpCuHOSeVcIA+BRx3ddo1oJXMynqdvkTopVR6BYs
	 Zs05R2+Qj0IKUvxIAKyVGhv+uMea7Ho/iUuWvnjJiZvFgYjW6sgwosR31oapXWt1Lj
	 3IXMceMSqhMaua8sW1G8YwyLfq/R3culU4TiP7zNpZ7vR9Yc8/VO08tGDyougdgzns
	 hLNUb9YqioiS1tTyU8fSLw0UCUkYpJK2PGoQzYHf/DXaeDAJtdIeCm2MhVColBKMao
	 Ty4b/e4l6kKFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 691A953245;
	Sun, 13 Dec 2026 08:33:10 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/2] media: mediatek: vcodec: Encoder fixes
Date: Sun, 13 Dec 2026 14:03:09 +0530
Message-Id: <20261213-aries-vcodec-fixes-v1-0-912e71c0e397@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqAIBAG0KvErBNSwUVXiRY6TjUtKrQikO7eV
 MvH91MgU2LK0FYFEp2ceV0Euq4AJ7+MpDiKwTTGaaOt8m9dnbhGQjXwJQhuCGTRRu8syHBL9AW
 y6/rf+Qgz4f4+wX0/2us3B3YAAAA=
X-Change-ID: 20261213-aries-vcodec-fixes-b6fbe3c3da63
To: Tiffany Lin <tiffany.lin@mediatek.com>, 
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Alexandre Courbot <acourbot@chromium.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150789; l=1079;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=sgDXqbab+DR2Mrd+G0XAxzbr17ksR0zHOpc6upbWF7U=;
 b=XSJezSg0QcGqNAnf5EpAR2ntUJFo66z5jEiD0usTmKxCMiyeSrUUyR1dKjKy2zlAdBXP+jA/9
 gJkaGf5+JVGCSV1pfgXPur3Kjf7NV2H9CyTih4iGyX1qSBVD7aWp9gG
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Two encoder fixes found while adding the MT6983 VCP encoder: the default
frame rate is inverted, and the first job after the H.264 header skips
the parameter changes of its buffer, and is queued even when the header
fails.

The second patch also changes the behaviour of the MT81xx encoders. I
could only test it on MT6983 (OnePlus Pad), so testing on a Chromebook
would be welcome.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (2):
      media: mediatek: vcodec: Fix the default encoder frame rate
      media: mediatek: vcodec: Fix the first job after the H.264 header

 .../media/platform/mediatek/vcodec/encoder/mtk_vcodec_enc.c  | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-vcodec-fixes-b6fbe3c3da63

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


