Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150831;
	b=I5gYvefVP9T6O3O/1DaobtPBn/K9i6UI3CBe3esYcX0Aa6sKNqVS/+j4EOwDsXuOCWR/
	 xexUe6NrRfnM2U9HkqJpZ47ycWuG/93VIkFvGRIiDE47+r29MVbCEDnhEUKsHPIPHNABA
	 p6W1D/iiqw1q/cWBPF8wp4Wa64npQfU63F5/WD+dZbcewDDMXWsDOudtGBuHUN6SipdtS
	 gGb9FI6BKxvxaONXZ0pFTFqtyNfBfvVqaMxQZJfiWMxcW0u7C+Ycdwbuz4YQFrgMsENc2
	 iNfc5IAsNAJH59zhrEkYmVpDzLDsRnWmSD5/6ROjhghH6QUOvHOsECF1dZwg4i5W9Lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150831;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=NlJNc9zVxGghXGfTq+t0FEuY6bb16RrCV38kGymzcTg=;
	b=nybAbn2XaiHxCpGVm1Kqof9Z86wkTpm/rv2oK88Hg1CYSHnRVdh1rDXRc1ZxT6YPSTcq
	 q2vIdCvQ/15b1SgmIx7N+MxQf8KSBpxXXcqrNDSmP+4GAoRfUDK7zgGZNx58DBQd1Lg/k
	 iCV2X9wN3m4HX/2HgjajP2dVQZD6tRYUwkguExzv3z/HJ0xNaGCfWy5OzXpAFAA1Y90FJ
	 bVg2ocWcLMs77qU7cKgNVBmCUj3xVmY6cBuSAuPC0WcP/zH+PjIKJVT2CQijVQr7RcFou
	 s3/2i4z1XSUrmhIv/LbBPRnDWlKtLVu0RZaGzyZ2I8wTtfBnKpKkYtcZuLocQ4AiYgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Wt/LecEz";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771B760A2615;
	Sun, 13 Dec 2026 08:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wt/LecEz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150831;
	b=d60lncN1OePeTVfST6GEtzaYb+EOeHmE+06DpQ/HlvKNymou0m5x2kX1m3p2npWAytzQ
	 wEGBRwut+/rcaV3RiF70VZzzt/820fW05vbDQ+yWlMhGi/EzLZ5PcvZEuZFbjmiOQHVKV
	 ruPQ8qyM+6kYsQe+UrjrPkehM91g1FUQwWtII2JfcEi3ZezRg2BOEWS4WTLZ0qkY0TB1i
	 WPwtMpumqmgNAdLs0xUaiw2XKfTzSO+puLqGf9BX9GD1inhRMDOwXX/D94nDhJOw2US0q
	 DwbLI+5CJ6oGq+1UEoHqw7k2PuzRVIB1jn+si/3tLhDeMJ08bCgJZWs9xmsBPVN7O4g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150831;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NlJNc9zVxGghXGfTq+t0FEuY6bb16RrCV38kGymzcTg=;
	b=Ndz+coz0JXNqZHDwlSHlgR72AxvD+Fpqmbq5tYrURjVYZ5DihLh+9JI4oS4V3DumcYiR
	 rkIGJQucvAITXov07ZhB+BadWrT2LvaVzrasj77Xj6Gv32YZHBcvJ5to9ckOYFaVwQXur
	 7kRSMA/04431L0pX6mjo0pCG70eiWrdUxpZPLMQClCTaHz6MZTLPFnrqfi5YDxYevoFT2
	 6FrFSwleQeTvn+HgHlmy4wUP0IPKUMt+YnbvJeYQf9NILOST5OrCyNoeuertBcOXbypbM
	 y76WDX+JIW9ES9eDvg4mBRJybef4cDnuUwjJKHHzZW5V2K9HpgaFpmd9It1/pruYT1A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BD8E51F00936;
	Sun, 13 Dec 2026 08:33:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150831;
	bh=NlJNc9zVxGghXGfTq+t0FEuY6bb16RrCV38kGymzcTg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Wt/LecEz7lhnXO71aqyfEu5r2dgW1Tib0SjlNqvp/yIDo4a6OsWa1vJJanK8weNBX
	 DZX++BurtxvzT5wQcTLnp7XllAn2r5Ug/hyVh+IrLQ1ZWk3n/JPf0SHuQat+aFjXq7
	 mhdF+UpK/tXKm69BKXM9jXJ8IiVyAMonGZYfuYxC/IVchGF2CyvY9FJ/C4fEnD2sA8
	 8SQbw/dcmD+DYKH6Hr16UXqFvIkpRbe3+RNCNWKBtyVHmqPQE9TAMB5kdmFmoWdNew
	 jl7VFgpZdIjS/PI1/sIm3lyHWuLHFXL1b+kZQrL5XB6z4CGrUvL3aS3vBDNeQjJyBc
	 F+fLpcT3p+65A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B301532DA;
	Sun, 13 Dec 2026 08:33:50 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/3] spmi: mtk-pmif: Add MT6983
Date: Sun, 13 Dec 2026 14:03:48 +0530
Message-Id: <20261213-aries-spmi-v1-0-1a034162f18d@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3USQct3igtxMXQsL08QkY6NESzPTZCWghoKi1LTMCrBh0bEQfnF
 pUlZqcgnIBKXaWgDr1cOdbgAAAA==
X-Change-ID: 20261213-aries-spmi-885ab32a965c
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150829; l=1322;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=wXbkE8t4vSE3WNSn1zR+5A68gFtoLooPPplSl19GgNs=;
 b=Dh0a3oy7h4YmjAeTRymSZY1RtB0i0CR3NbFsbjUeIwBtq2gUGYQsdgcstNEpMj4+GIsgZurl0
 MpQZuOWmpDMByhHFZTS9AGmyiYldsCIv2DXHXGpnkPNE3lnyKEbSihd
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Add the SPMI controller of the MediaTek MT6983 (Dimensity 9000), with
its RCS interrupt, through which its three PMICs (MT6363, MT6373,
MT6685) signal interrupts.

A fix first: only the first RCS status register is scanned until a
consumer maps an interrupt, so slaves without a driver keep the
interrupt raised.

The fix for the acknowledge of the RCS interrupt banks was sent on its
own:
https://lore.kernel.org/r/20261213-aries-spmi-rcs-ack-v2-1-0a761dabc0b8@yahoo.com
This series applies without it.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (3):
      spmi: mtk-pmif: Scan all RCS interrupt status registers
      dt-bindings: spmi: mtk,spmi-mtk-pmif: Add MT6983 and the RCS interrupt
      spmi: mtk-pmif: Add MT6983 support

 .../bindings/spmi/mtk,spmi-mtk-pmif.yaml           | 26 +++++++++++++++++++++
 drivers/spmi/spmi-mtk-pmif.c                       | 27 +++++++++-------------
 2 files changed, 37 insertions(+), 16 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-spmi-885ab32a965c

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


