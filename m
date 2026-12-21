Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797854985;
	b=pM8M9UZZe4cnZ95idfPNfQMWWBOJDV0Z2iatN08lnwa7HplDfcnUZMJstEbL/8NaITgt
	 U2vFTt8PgHoiOKo/KebjFiq4AcT0qReGwjg8cnw5dJ72+Mwxl35nS1JfKcOAk5Oz0MDnU
	 fuO1ySK0/2zTc4rGc3MydO5V3BB4n/Tq8RzGLStTMuUIZ8Rb8Wm7hohiILihD1lFatwPh
	 0SnOHO+vblEqnVEy1sRBrS7DEP9yfWQy2k41fIa81bIa4fOuG5rSiyP7SogSQyPUeRRNr
	 BlG71/w3NEJSOiWLkMwlE/yXbzPEf28N2DdJT0jzdPRqCNj5GYhcmBtd1uLVaC5E9XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854985;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VLxjCQ/V3hu9zmFyiDXIpJYQXG2hjp1jAhYDOevBJt0=;
	b=VcxCAGt+fqAriQpeqLWY4fok0LhbIW7MShITJdXXIw75UeNBxH1b76G8nmtzvJYqSZM0
	 X8HMLVCF2PXFh7KStf4RmewUbQb1YkGfID/tSW0S7OKeEOW828+DrG6fKpgj9EetuxnID
	 v8CTnbG/RhgPBGOXTHSMBN+DJPXINMjEtxTfdRfcoQqKaQw2ZrtHlQgumDIMcymvFg5T2
	 xjZLvEviaou1hmSQUOyvTJ5rw93T9hXq6u1CAYJ9lSYZ5WmJxp7Iuv2U4+crPfnWKgRPy
	 4pn7MwYCyZ0YMN3STlmgeXF8XeQ/i4FEIf3t5p25Yr16XjW8K/2kIdRb21Lf+hxO0ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOLkLcux;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB980606A31A;
	Mon, 21 Dec 2026 12:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mOLkLcux
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797854985;
	b=1QenEKbl3nAXM+QKoT2JPGskf4sVsi2QEvU5uA3geed+ffFJ3WG7kqkzrmGoKBY7kzLO
	 5iQvtI/NetF9LHGnCr0kFLzuJ5jcAugtwLqZ5DCiOGfcfvskHKZC37StVYt8woZUBuK/h
	 WA9tFQRzwsuCS5J3ZajIhIS36oeYbmNfo0p89h8quWQQvWVcpmLRC727jlR2fzNofZ1yc
	 TAuBE0QUajs6hG+DnjpPrpkY4ZoKn7r3tq7PReY6SvphpdLa9B9t7AGud70AouKc9/flR
	 rdlippMp3DTH/qA275hl+7sLcNwK1pFRpcs3yH4l0GNF/suSY5k0hAlMbV0/FoIeqRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797854985;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=VLxjCQ/V3hu9zmFyiDXIpJYQXG2hjp1jAhYDOevBJt0=;
	b=LANz2fq4Rp6RgjahXPMN2rYKFJRVloNABc6oaVgOoGsGm3by5phKOwxCrlycjPWR1sJ5
	 aW0NsSAAtQfIBt03PHLk1H5YMZh8VsmC7mZ1oFDDHCe3kWZwvwpjGop4kyBIEpTLrY93m
	 ej/4WZWtuJv5PGMzAAR8G2pxSsk28pPY+psrvukAgPQEUfEcKfg88ExS4STh9veRPUroZ
	 29B0N8qCOqH1QFU/+GXhGPv2uAkzM8co1N4dX9fix2Gfctgx6s+eVnI+yWlSqY8uQhRpC
	 G0Xe1EZh8pr3+olPu/VW7MtjVhzi8xi97KgrCDF/yNxmNSbr6VqsZYpkdCUHbWCsBkg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1BA911F000DA;
	Mon, 21 Dec 2026 12:09:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797854985;
	bh=VLxjCQ/V3hu9zmFyiDXIpJYQXG2hjp1jAhYDOevBJt0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mOLkLcuxQrFplxDuy5gC7LBdERswBMlHPJTDMP56GymJXNfWuxEXSzQKycPe7lpXu
	 IINbBdFit6JPCF7o/l44yZP4gbcechlzClj5OFgsv8X7R70AZuwNU62pMVWpKRVtvJ
	 38uehgNDWqTy1bUu+Bl1gfuavg8b8I9N4w7RiDd7TQUphawTQoMll1fovHeVhtoioH
	 AqAX3MJtfU09v1EKHQ978enHzxppnqjP9k7hivxTU2H1ILVlUAK2iiBX8QMX2769RA
	 tngBqGuqLWsIl6vQml7FgWUVXtJpzbyGni8s/1AabwOEEyXtZNns9Fg8w83SKVs/X8
	 ITyI5CMEnOK8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9D3A156221;
	Mon, 21 Dec 2026 12:09:44 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Mon, 21 Dec 2026 15:00:10 +0300
Subject: [PATCH v4 1/2] media: i2c: imx258: Add wait after enabling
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
Message-Id: <20261221-imx258-add-reset-gpio-patch-v4-1-9ca08107e0f5@mainlining.org>
References: <20261221-imx258-add-reset-gpio-patch-v4-0-9ca08107e0f5@mainlining.org>
In-Reply-To: <20261221-imx258-add-reset-gpio-patch-v4-0-9ca08107e0f5@mainlining.org>
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Ondrej Jirman <megi@xff.cz>, linux-media@vger.kernel.org, 
 phone-devel@vger.kernel.org, Muzaffer Kadir <muzafferkadir@mainlining.org>, 
 Rudraksha Gupta <guptarud@gmail.com>, David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797854982; l=881;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=g0l9zfCkxvzd0LTldQgdMQNkrErqUN9ETI2B1PKp5Lc=;
 b=YGCfRqYe7pXfsK8CXtE8dvOubFhjpNnex/tyyqI+6G87smJc+Qo1GSvg6rcANzYWqNarF/eGC
 7pVG3uDmLvQAIU45Hg389fgAhr6Cyi2FxBKC9Mop4v5qwBAj0zTmkWh
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
Reply-To: muzafferkadir@mainlining.org
Content-Transfer-Encoding: 7bit

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

After enabling the sensor, a 0.4 millisecond delay is required before
the sensor is ready for CCI access.

Link: https://lore.kernel.org/all/apF5oxsCf7MJt1lk@kekkonen.localdomain/T/#md6a0411e81a2e3a563c935348f2fb4f3d52df64f
Tested-by: Rudraksha Gupta <guptarud@gmail.com>
Reviewed-by: David Heidelberg <david@ixit.cz>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 drivers/media/i2c/imx258.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/i2c/imx258.c b/drivers/media/i2c/imx258.c
index 14a8089653b6..81b1e14320e7 100644
--- a/drivers/media/i2c/imx258.c
+++ b/drivers/media/i2c/imx258.c
@@ -1131,6 +1131,7 @@ static int imx258_power_on(struct device *dev)
 		dev_err(dev, "failed to enable clock\n");
 		regulator_bulk_disable(IMX258_NUM_SUPPLIES, imx258->supplies);
 	}
+	fsleep(400);
 
 	return ret;
 }

-- 
2.56.1


