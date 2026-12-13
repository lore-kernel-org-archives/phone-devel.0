Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150799;
	b=MctGyDpRZxPYqT1a1VI/6gyoOtPkpkILUTqxMDjMUenNinjhGRmXfNPb1WAhPJkNhY1D
	 qJBSc5coLSf+Rr44ucAcTTvvtM+Ta257xn8iifTL7CFFAEL2m2i8PatdBej743YqlzQS3
	 zDNhSkM7G1ebFqF7tLb5Kkj317e8Ls1An1vF9oQ03JNaW4sItEygPdZF4wmaFXOZYnHnd
	 xRfNoJngPt6Ebjkne+BjCvK5XqnXFnHXukk2fmkXAbSsxO4arb3R2eDsDKN7E15CCTrkx
	 /BEba4/tbznXqhoEqBJvH/oxGHXWd5I9FXowYaaQdcJ/ulvlwjSrAF+AwS0LdBCXYeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150799;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cbGWdDEgnfjXCRR9udQv73lFV5yza01kKMMJNWC/OxA=;
	b=EKg9Qo4OUbN9AaZvnaV21D1Bdz65fqT/Yf7ICW7lDvm4w0TqF+O4wobMyfcdZpj+9X64
	 /NNumabvBDhnsWbkk8rL1XMl6TFVTOYXAV5yg9KoJo7o/IK6GhA6lq0lghThGlw1Stn8w
	 bI8nx/o1Af35Bn+sVaqMA+cnTzWtn1XVjijNJwLAAcQvJ/MQTsBhN3E2dCbAXVw7RfCH1
	 NYl5u/IsILLBUgI1dgTE6oMZQtsQKlrknSXeoyX735e3Tys3AycrQmc5oYK4mHdZtRyhX
	 C1yAo6d6eRor7oDMNXk4WldogIHn11OBcmtn3MHurbLxfV+7SW4YSzMXsZvGw2QFXIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOFAAGzu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8479D60A2619;
	Sun, 13 Dec 2026 08:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOFAAGzu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150799;
	b=s7yOB8dPRqrI37Vcy9f4Y4+Zhlw9JEEzDaA68a3s1b6oXN0rwOR9RfN6e8aqOjEpoFc6
	 lBHQetgCIcGQNQ+nq8d2Bi93Mb86WBov+65QTkq5nNPDGfMBCQS1TQ/9gUJDChBlPJcWk
	 Ad98gagt9x4R/xHLSBG4+yVbvxdKyadLCea6b0RAYfvP15DHYPNwBVjZ/zgTyQG+tD20t
	 zt1yx/OpXw0dBawCGlz3t/pjs+N6fnV19d12q5qG4efIhaoc8c+9F/Q7tuP17qZrCSt+F
	 9yFKyacsb5mAoVbwGqE9yOKkWba+gYtvpXvUTknQMdS+DIOP3XCeUoTCpxpkXQcA7zg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150799;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cbGWdDEgnfjXCRR9udQv73lFV5yza01kKMMJNWC/OxA=;
	b=P7yR48qvITsMvd+UZa68aOFBh7/QAlwZYO03o4lhdPnY2hwGHkIW/J4w8Mdj20jay2r/
	 7fMQ8P4sH5mSp8TWQ1htPW2OYe9c+O/sJF8gF2kecZkWktyBY+LlIJH0BkNjIO603QlHk
	 IQzwtWWvLmol/M+tYtzU7Ur9U+EZsuYOHzD2iLMqR+5IaKjy5Z3d8WcwRtp15OG0TTvbg
	 UklOfWD/1ZuFedXq920EW9nPyeIhgdVubtkC1HqiDS8BpQFPrCxn0jKl/Qj3Qfk6oVC+I
	 yOn732bLc/PmA29Pfc4jXF9ql0V6yAudEhnw+qwUQp0apfesjT8+5OfPdS/vn6nlmIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEA111F01562;
	Sun, 13 Dec 2026 08:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150799;
	bh=cbGWdDEgnfjXCRR9udQv73lFV5yza01kKMMJNWC/OxA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=cOFAAGzunxwZkTGbkZbShl6dIEb1iX7PQg9pnyBZKQwXHnxs88C7+vsPJWeUw+p1y
	 AQncskuzwq4yGz+5gUiUf60IHyEXOy0vLVei2jPaV12kkZqe1xtQnJBp8ZK1yfLvVI
	 faQYnxD8VQVQJw27E+BzVBSqhzSubW/zTj5c+tNoUe+RXu3kMiQNFWAHEOLmZ7JpH7
	 MbAmlD4sO11pEpqEbuN4o9+p+zhFBxVf1zNnc2IVbjdOShr0Gr/6jtpaWnxG+jT1ds
	 jTDMnf6fn9j2X4BIatueOURuBYSdlpai3IfKB+IN4G3KHwkREYT9aDPA5LZZ3ZsX16
	 Cqck4uh0tx6zQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6C4A853245;
	Sun, 13 Dec 2026 08:33:18 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Date: Sun, 13 Dec 2026 14:03:18 +0530
Subject: [PATCH] dt-bindings: nvmem: mediatek,efuse: Add MT6983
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
Message-Id: <20261213-aries-efuse-v1-1-7e602b459359@yahoo.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3USQct3UtNLiVF2TVMvEVMNUE6M0Q0MloI6CotS0zAqwadGxEH5
 xaVJWanIJyAil2loA8/ah028AAAA=
X-Change-ID: 20261213-aries-efuse-4e9ae1e42f11
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Lala Lin <lala.lin@mediatek.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150797; l=973;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=nh4HSO29rcYJ2vpl8Je+nis3vMu8EPVrNBSKP5gcSRc=;
 b=dDUO4A0q8g/REksaPl1BQGkgQ257LDMhIUxNnqLLOdCLjt9v305OAMR0uRRcj5yvbmFP2Z/H8
 uJsucN6xwxXAO0hJHi0p1r0ue/IF+cPUzWwvXgkBvyjKsGDCLwSfYGU
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com
Content-Transfer-Encoding: 7bit

From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>

The MT6983 (Dimensity 9000) eFuse is compatible with the generic
MediaTek one.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
 Documentation/devicetree/bindings/nvmem/mediatek,efuse.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/nvmem/mediatek,efuse.yaml b/Documentation/devicetree/bindings/nvmem/mediatek,efuse.yaml
index f9323b3ecfc8..e6388647b3cc 100644
--- a/Documentation/devicetree/bindings/nvmem/mediatek,efuse.yaml
+++ b/Documentation/devicetree/bindings/nvmem/mediatek,efuse.yaml
@@ -44,6 +44,7 @@ properties:
 
       - items:
           - enum:
+              - mediatek,mt6983-efuse
               - mediatek,mt7622-efuse
               - mediatek,mt7623-efuse
               - mediatek,mt7981-efuse

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-efuse-4e9ae1e42f11

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


