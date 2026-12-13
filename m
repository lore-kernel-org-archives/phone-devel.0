Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150788;
	b=MkrYDDpsQI0uiAYV8dPgcn8bme8dWSd8XGwVMoBBe548JgC/LGIzD4n6xKmaA6Mtg7Ic
	 SN53uSLYBAMEFGIryqaeD0iH9t7uSVHIbA//XcwkionrvEpiDP9khsjzYDSPLwN8yW053
	 u2qd+kdQ27mBpPf1tXfUfL+DBgE8FNsXWfXz74FrXfRNosyuRuyvh+BYXb/4nqoLxq4iy
	 QGPSx0FugSj80EgS/w6YRJn+JMkIBCGscwLoEEH525IzLSVBLKDRLT4viJ/8b2WjA5Tff
	 HX8oW++dTLwBonC2ZC8iRSYFwiAWe+iLRm9rDndyFOY6plnsvRUotLfrT3wSmZi8L9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150788;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=O9eNcIWkRkS5geRlLVVGv6Lj5YI9hOc5zRALIcqOAn8=;
	b=mN8ao/TioxwRTyNDliAIiQu9arGsL+uQ24qU30Ou5mMQVrU47et9sStCO+CcVgw2vjxz
	 hxWS4XsvTyEpPUZYAcsrMXGfaGBUNoFOWjTaQv6gCWKebbfYH01UDo7g3iwWmtTE/z8Ak
	 FvyanOdm019ZEEMHzBxHqMYOoMlxTfp7k57qpf+fT8PZ+KiTQN3hsnNRU7S10Maiivb5E
	 62DT8myPfdv7isGAaHfb7QU6zn+VZ6OIRfK/N1MxVuF+4FZX7WshmvVBI3k3w/Nu7GKx2
	 HMj3YSSGaBvjg39PH+KEcnhIenZj2KQWZDZtJInbbjDHzZFhhiIbi0asuTNxHOD0i8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOPXpupV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47C30606A6A6;
	Sun, 13 Dec 2026 08:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOPXpupV
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150788;
	b=3fH/qswmDQV1QH3VWAgNFcn4XOaBGbqj9F588OYq3cpZD9zCUdrUwPbU1KGBbGNcEub6
	 Yaq0XRnyOEmEJnK0N/pecqU0p50gyCXrkaCu8Xrd6LL5b0hzUufiClXGY2ZUUBJEkPHlg
	 jRenkQ8YGlstOhN6iyaa6ivoG57Ja+16z6XbBsm2m2mt8aO0H4oIsXa66EvPbJBaklJ3p
	 SurnYYX3Cp16V5sSlO6/LJWuNm4KbcMsoG0H5XzwYE8ZcbFsErG6g+nXfPlKU0JYGZE9c
	 ul1KAfeal47Yqq4y1DHwkbi2qsZqvisXFRxU6y1VzdNPZjuzKY89Zg5taxp647ZVMnQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150788;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=O9eNcIWkRkS5geRlLVVGv6Lj5YI9hOc5zRALIcqOAn8=;
	b=TNcjRf6OVvprf4NiqkdhCNKl8gQQC8rQZ8tjiXUHSjUBtcgNluWa41399HOFyqUqtWHM
	 GTQqlYDnEvthUGukPOoBEsfzhCfXfFdGJCPlbQ98q2AX/6wNwYRDPAdapxDwSt8UQ0NDG
	 u/0w51Mc+HLYPnvHb6WA8HPfKhdDZxBU8i8GHlkrGIkEGWuH0JlgOjj2e6OTzQVx7XwqR
	 1ETYCMIKX1KnQrWp0tE5MeJB2O54xrSQbiA7C9k81+EV/2mxKb48BgVSKn8s0sx/i2FcP
	 ja1zJFv1+43EOIgHnWBOd2mkMsiV8oZmDTRp1WAoKx2t/78WIM0KslAwtD2IesA49jw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8DAC11F01573;
	Sun, 13 Dec 2026 08:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150788;
	bh=O9eNcIWkRkS5geRlLVVGv6Lj5YI9hOc5zRALIcqOAn8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=KOPXpupVt33Er7FGaB5qLKtSbCqQqkGo6WsC1xDroyYb7vmh5yIyDCqQnEd81WB2f
	 GauYXGGoRpcd/tEmCWhb2m9MuNcwGixjxw6+moCltRMzKCv9PQKB3onnAwHumK8nC0
	 uBs8M3KGUZTvExjIS1WYLhuaeGwzL/VKKquQvmX23yEKIqW9Kv6Tt7T78j05Tqiy27
	 kICk0Kz/DinGCvF7YakEp94DKh186a64AI2CZ7maPoE1k0+ibA2qVYsdYpm+PfSmuS
	 XNeZqex01vxOIUh/XtnVs3V5QsQaHla+EzmwjM/l54JgLLqF/Tp/32zrgGKjrn2pT1
	 NWbJA4OsbfcWQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1AF2953277;
	Sun, 13 Dec 2026 08:33:07 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/2] media: i2c: hi846: Runtime PM fix and 24 MHz clock
Date: Sun, 13 Dec 2026 14:03:05 +0530
Message-Id: <20261213-aries-hi846-v1-0-77c9ee8d1cca@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMyw5AMBCF4VdpZq2JKRq8ili4DMYCaRFJ03fXs
 vySc34HlgyThVo4MHSz5X0LwETAsHTbTJLHYFCp0qgwk12cy4XLXMsKMdd9RmVVpBAeh6GJn6/
 WtL/t1a80nDEB3r8wRTSubwAAAA==
X-Change-ID: 20261213-aries-hi846-91146b3e8950
To: Martin Kepplinger-Novakovic <martink@posteo.de>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Martin Kepplinger <martin.kepplinger@puri.sm>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150785; l=924;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=G4lmUgwYhBEMHw1ccWOkQA3kbXcyLNbW73GXfl0qgTE=;
 b=/2RsUYdTt1t6NVr//nXrxBKAYPhdCBugX9hFF2JRHzYEZhoeVrj9GhSbIvs37siUTsMqN1Y7r
 tUQow7nrVAOAqAErSbLC4vFAQRSjSGcgpTfLsC0UP/BGZVwwEYEZ900
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

The OnePlus Pad clocks its Hi-846 front camera with 24 MHz, which the
driver doesn't support. Add the vendor register settings for it, after a
fix for the runtime PM error path of the control handler.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (2):
      media: i2c: hi846: Don't write controls when runtime PM fails
      media: i2c: hi846: Support a 24 MHz input clock

 drivers/media/i2c/hi846-24mhz.h | 623 ++++++++++++++++++++++++++++++++++++++++
 drivers/media/i2c/hi846.c       | 156 +++++++---
 2 files changed, 733 insertions(+), 46 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-hi846-91146b3e8950

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


