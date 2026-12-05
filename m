Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796439325;
	b=TQoJq1gy/k0oE9yXLQW7gQ0DXWmcxG/TDSw8rfx+OwyqByzw5SzrB9ZfSvMuyO/C76rH
	 MTx4Uptyzj6iqoKYmVHBPsPMkDRgwbDsDFstxsAiJzmRcKPca3H5Hm5DEwjV7zcp6zo4h
	 A0nPTeZt55uCxuB4XuOsLiEreOKHIhUhsrIF5fkfh53QQCyXNWi6c3ibrfHOyWVmPISpe
	 rQccj6v055pKg2hVLz2F6f7rx5r8PAevgGBTQoSa2Rg8BKIoNNENGU2acgjJRNxzxLcm7
	 1hVjITUFzG/qGl5Tj1XqDdekD6KfETG+Tzrdy92RKA8w3lklt74/6FYAaK+KASIWtqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796439325;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=v5JQYFVjBPoc2DyP6e0lgweVL2K/yI+27jYNTJYx6vk=;
	b=1dvWQJMgBkgtXn+rVFIiWwgwAPM3uCg9chP0qtqdJ2u7wdMqGVtH/GfKe6J5w6fkEjzD
	 hR871Tq3UrZlw9PD7RaK0Vnu61KyLC7kc22rGc1wkzn9cuWQhyjzf33iw14UGc9B3rioc
	 0OUMsHvCVlh/av9pwyVAyt2KumXgRCGTcF5EsHuVwqWeBGcnEV5KVBkIJgSXfuSlsmeDt
	 +ejq7SKi+RslyIgWFiamEgw0/Bhd2kmWPyY+LDN8Yg1Zly9lPI/XfXeq6zPkb0LYzpuz9
	 DlTN3ZHfXgpOfyIpiQk/ZVyt4DcckgowaKN5Aj0UWNa3mQtII3+sCtnUrnzXwC4Sxnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ylklw6Yu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F393606A334;
	Sat,  5 Dec 2026 02:55:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ylklw6Yu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796439324;
	b=AnRa++7NfTudakilcDgpEer/OlDgJAc5I1XfLM2oXqSl7QsCginKbik96a24X/C8XoPh
	 t0LELt7fZO6TbpsQksqmozm9seRybN+Wtf4tkLSjT/CAU0LaQ32DRKEdZNohf7tqcNwa9
	 JChBzV9RAAfSXI7P6oM21sNzYxlwyeRaxBgDX5PwiE9gD4srpsF7cNVwJ01rD+Ypjhpyy
	 EGFU4ZIxmFYJ/mkyW9Ga3ANnc6MAcNn/IlC50NUf8TFOoPrEDx0eVFnIeDWDaIenT6tZW
	 VOLKmS3vBAxh7TW5sp044l3mJzVnUgege0K/AszmtaSRWlUJSH0p6N4hRSZLsiwMmWg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796439324;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=v5JQYFVjBPoc2DyP6e0lgweVL2K/yI+27jYNTJYx6vk=;
	b=Pz6RdwZK2Wq65S94vYXrnIHqoHgvY3URfU5T4Um7uV31twfbtuQHdLKmuka0OFa5Hr/A
	 JwyuliidGYX/3ZbcxMhcMq1WuxyZtrj9nNTW+68VGoGH0COFZ+q//KcJ0cwC5Q00qEUxO
	 PrsDAxlUST02VP40PW6kNlEp8TbXlljOcu3YK/rAqGGcgR6tl0k20Cr4DG0kMwsrQ0rhb
	 /ArZYHLK6Ko+tdXPmnWVBvkVELBLREuUUBoj6zpVW7d20nnRnQJdpD/HL77GskLTekBmn
	 RO33Yj6dI3Z+l6VDxe1JuEkdOAv5gbjPdA7wVfIzm64pi1wYZvVg4wdxyY/FYVfJ2cg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A75A51F00A11;
	Sat,  5 Dec 2026 02:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796439324;
	bh=v5JQYFVjBPoc2DyP6e0lgweVL2K/yI+27jYNTJYx6vk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=Ylklw6YuAPcYsUybFcmuzs+312iWM7VO8mCREfHhfMo5buqTTCWapLXwhekFelwKH
	 KAkqKBf7TNZqo6INdP91ev0gj18QcfmdxIDCVJ8fEeVFDZ8UXlb7UblP79nb45E/9G
	 5NNyaduJ2AN3Jz4MFs/uZy5MAE2uLB+zlBpnQyZe4yaU1gIqHczyF41jOXx7UrJtor
	 PWEwlFaZfM9LuctQmrynoVXm78K8hLu44he5TUEq9DV9qfusR5xQUBbncVfyIMIaJy
	 KcLKD6PAZMjyrt85y05oGDO4C5neruoBnfrdMzKeHDAipuYdBgJasb/fPgDW1xm6hw
	 /7ochikvAOavQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 379DE5013A;
	Sat,  5 Dec 2026 02:55:23 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: rva333@protonmail.com, amergnat@baylibre.com, me@adomerle.pw, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v7 1/3] dt-bindings: soc: mediatek: pwrap: Add compatible
 for MT6789
Date: Sat, 05 Dec 2026 02:55:23 +0000
Message-Id: <20261205025522.1434-2-iasnezhkov@gmail.com>
In-Reply-To: <20261205025522.1434-1-iasnezhkov@gmail.com>
References: <20261205025522.1434-1-iasnezhkov@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796439322; l=1081;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=Z99fJfbp15NVHE8ZR7p0suhHFAZOhmtI6grzI+nlj1o=;
 b=gGoLesrGDlVdynNrfIp0Uu3BZSd/T4zpWd/wAbVTkLAnkxb0sgib/7lQlmXccdR2SMVuqx6M+
 3O8qUedDdTTCDiV45T5sW/qo8ncEt5nrrcIsX4ZRhrjQWKBp6O3hkj+
X-Developer-Key: i=iasnezhkov@gmail.com; a=ed25519;
 pk=hQgXfiWi4ukk2jh4BHu1vRVhg9BUivo//AFp50AKMag=
X-Endpoint-Received: by B4 Relay for iasnezhkov@gmail.com/mindone2026 with
 auth_id=1643
X-Original-From: Ilia Snezhkov <iasnezhkov@gmail.com>
Reply-To: iasnezhkov@gmail.com

From: Arseniy Velikanov <me@adomerle.pw>

Add a compatible for the PMIC Wrapper found on the MT6789 SoC.

Signed-off-by: Arseniy Velikanov <me@adomerle.pw>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Roman Vivchar <rva333@protonmail.com>
Signed-off-by: Ilia Snezhkov <iasnezhkov@gmail.com>
---
Changes since v6:
- None.

 .../devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml         | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml b/Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml
index 6546eed..e85e221 100644
--- a/Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml
+++ b/Documentation/devicetree/bindings/soc/mediatek/mediatek,pwrap.yaml
@@ -34,6 +34,7 @@ properties:
               - mediatek,mt6572-pwrap
               - mediatek,mt6765-pwrap
               - mediatek,mt6779-pwrap
+              - mediatek,mt6789-pwrap
               - mediatek,mt6795-pwrap
               - mediatek,mt6797-pwrap
               - mediatek,mt6873-pwrap
-- 
2.54.0 (Apple Git-157)


