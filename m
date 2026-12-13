Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150846;
	b=TiWD7cxbICw7E9Gsy/WBR3Obi/mGM+gF46nI9kxN6QbQ3WZsKosPq/0gIv3HSQs4DOGq
	 7z6v5omEeorqEJM99QXOtSPP/H6vDB+Xiao60lgy14QIKPCiYLtPL4pDRGzhkAL8pU3xW
	 Iwejp5GnGotLaJrfG52CkvdUHxu+RAkhx5BgDYgwUoa4Q87iRdLmfaqGmO6cHq+jOQ+zE
	 p8Fud7yW8eOGiWKezqg+Pylir+hQkfxz8mW/G/ZG7tgbPpX99I2qPM9YqWFVc5RBk1l7t
	 Zld7X2GEgG3YB5RnyueNAvcpJdnlboY347Mzsgu0GiBokTPglt/LsyIOSq8fOckI5uA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150846;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCGhaPV0k5HZrUysb54ixxYc3t+IjQpFuEWOiR/u/bM=;
	b=zjEfbYM0QKGmmvdq2ZWpz9V7McKx9Pb0AQv33+/+zeuzEZ3HtyxYSNRFeyQQIjinM18k
	 zomStyOPwRk/7c4L8eQ1Y0sabT2YRZS0oKSg7TXpW9DYsJfvJZYEMYQur5kOPMF6E/OQi
	 LxBOfg2XEVuQv+oP/j0YWfHZErG2NM5SvpFQHgLtG9hWLg5qpvgIhXtW2WUqIn9FidY74
	 t8KFkBODKKEBmc05I/soalM1Oh0dBTzq3QfdoobK84S8yiubpDjSv1ErHTWuWi7Lvtxjh
	 WheO2+m9xMUzrTMOfotdX/uTun6R6rZo1HuWxgClmrqF18Y8QfOfsyTKo90LOeNy7VQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHKm72Dg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C1C96073144;
	Sun, 13 Dec 2026 08:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aHKm72Dg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150845;
	b=Wl1aR52q+hJi8HbtsOS/0zDtiFGxYqIZXXYdy98FcTmc8fosUPjYyKxHne1SBYMrZYGN
	 neDNFzyTKfb6z/HTVFFqPbHwnrJtIPFzfu0GMhr54RUoM+svFYDP0QrxIAedGTMkB1Xgd
	 gCZBj7GiFdgqAPP6fEU3SDMGwkEBlO/AnBLNhYiw2AQ/HsuwzrVIv4n0E4xWhlhcJKTpo
	 Tm5/Lf6cioR17/8DPNFM3tq3x9iq+ES/sl325Ep8sxK0GLZbFCeRQJU/5EH7wHPU+iwbp
	 n502Y4Z620p4z/CpymOCnM3t8quQhOTE5N57+/B52jPn+6b/RTvAghsaDvsZ9If/JOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150845;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cCGhaPV0k5HZrUysb54ixxYc3t+IjQpFuEWOiR/u/bM=;
	b=1cwe0WdUMD+78Q2fkg3a4okZkJvyYqAwCGYUMiXGP8uCr3Sxgk53OPlWwhL05MtU5jup
	 mp8wEc87gtTbh79LdcroK53jJxwGiTuOF3y8o+oE6QbIaWssG6zP5Kzj1Iz2LDvoA6ypD
	 O6sYxEQDkivFs5YyRQftFy/CekioZ2Zf/2XH1Q4J6eJcj66t5o6yW1Q/EgY5mtzNswvCL
	 5l6wKjVIiM37N9fs0tmyG5mDaEfua2gsmjSL4K9DV5OMtvhYTtloQOEBhX9GvVmTuFehm
	 kNGIJWJLwrA9jdS9xkLzMn+U+kn0xsa1wB7Vi9A2j4ED8uPn+L6TlZYpUlirD6CQhCg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 289E31F01D62;
	Sun, 13 Dec 2026 08:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150845;
	bh=cCGhaPV0k5HZrUysb54ixxYc3t+IjQpFuEWOiR/u/bM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=aHKm72Dg/cA0PsjavOzfbjVEoQHjmknXk4sEO9ieqN6rBrNf7/8cdxjK6DcXZ1u+g
	 hcI6Jn+pMmTP+ybtQ3lfft7clH2QF6ZT9oH/B5WVwhpmWK4oq/8kWKVC61W83y9vET
	 bQWc/m7hMGrpo1bweYKYn8bmacfBCVaJVtUJ8uXDFi6SW/Inj51kRF6gKP2wInTHpK
	 O3O3syLMdvk2HAvUuOB1bApJ0NLyxKyEPj5SIpK0Y2HJYhs65QHWERcjh3LRtSaQr3
	 wPTPwLkDOoAQJrTKgZznNuF5v2YGIpY5S1IH43jw33cM86Hf5sd+pk4qQnVR6rp1aQ
	 HZpwXNqnv45lQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A1A255331B;
	Sun, 13 Dec 2026 08:34:04 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:04:03 +0530
Subject: [PATCH 1/7] dt-bindings: usb: mediatek: Add MT6983 xHCI and MTU3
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
Message-Id: <20261213-aries-usb-v1-1-6760cea7bdb0@yahoo.com>
References: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
In-Reply-To: <20261213-aries-usb-v1-0-6760cea7bdb0@yahoo.com>
To: Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150842; l=1513;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=H6clEg9XG42N1NK3gOqAccC3gh3Z7aVdJ9JyR39g09g=;
 b=lZSVJJnFtpZ7UHvFDkSSJA9zV6LUU02ZDY3VhnktlVXjuSxLrUp/qoKFad9s2hu7yE8FYFbjK
 24dgxHDGWcjAn0ueaXPElT4GljKkuDvGLEmcTEdZqz9IBzq26IDFF1W
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

Add the compatibles of the MT6983 (Dimensity 9000) USB controller, which
uses the generic MediaTek xHCI and MTU3 fallbacks.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml | 1 +
 Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml
index 231e6f35a986..3a534e1603c2 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtk-xhci.yaml
@@ -25,6 +25,7 @@ properties:
       - enum:
           - mediatek,mt2701-xhci
           - mediatek,mt2712-xhci
+          - mediatek,mt6983-xhci
           - mediatek,mt7622-xhci
           - mediatek,mt7623-xhci
           - mediatek,mt7629-xhci
diff --git a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
index bfcf13acede0..a2e2f427e228 100644
--- a/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
+++ b/Documentation/devicetree/bindings/usb/mediatek,mtu3.yaml
@@ -23,6 +23,7 @@ properties:
       - enum:
           - mediatek,mt2712-mtu3
           - mediatek,mt6595-mtu3
+          - mediatek,mt6983-mtu3
           - mediatek,mt8173-mtu3
           - mediatek,mt8183-mtu3
           - mediatek,mt8186-mtu3

-- 
2.56.1


