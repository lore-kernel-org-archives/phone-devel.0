Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796435369;
	b=YkLdZVQYWhI+OBSlhwvIhOOhNctRLrws9n1Pj/PGXOe2KcTG8QsgO4AiQP9ukgem/Ru0
	 vz7Mh2Cj/dTcuwymqTQroQrvV8Bjgnyt7FqYxO+bAfOjdN0qdyQMhkn4ktQsetSdJo0xc
	 t4QcvgFFKk5mmL/vwzuIkX2HhyYeC0bvMhVPG4yAjpkH25LchG7DUfrwDZ85YLNM5vzUT
	 GqbE0xvjRhX67b5WuN9vzKNKnZLaIn59gwSEvr7UiZP7qy+9wbvrGrv3M89sD2CHaMCKI
	 nS5Hj7VYH2DfEznNfN2PnbeTGaFyBzPTr18V5WE2CWz5HqcjuDty2RRbGuvNYWPzfUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796435369;
	h=Received:DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MHDKI/XgS/pZ9U6kkYj2QJwnwc1p0BBIwO72TtXES4M=;
	b=Bd9GuSWWTqI/dbM7QMSDZLj2+GB10ioyHvLEeI/ObTaMJB3Y2+9BXmliEHOf+RPaI7Cj
	 GnDiU4DYKx4HXTRFNxFAb2gjbzltg4Jz6kVSBEmT4xmUV/BiV5Fp2xMLy0XcmmS0Zp5RZ
	 KvS1g6rGmc3c+utlZQJ8i68AsT+3w1umI3+tUXWJc+RanMxvv56Tj417hi8TjNmRtVo68
	 5VqfsOhzlPMXTKfdRK/G41K26HNBNGNarjutWETw8hWJpE/2C96kFK/nHkV/K5YJtGZnO
	 8S99NkqzOqawzJHIvmK8VJe4Q5I+hqaSpsLFrfVd93W6u0WRL3kERx/cNogyIC3PHBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmhLyUfz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DFC3606A32C;
	Sat,  5 Dec 2026 01:49:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KmhLyUfz
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796435369;
	b=ISh/8Zj0RfWo+AeKzSMif5M93EuLir5N6s4KTLq2rsoS6pz0snvl4if1/mwOB5N49CWK
	 vEI3b8AtHxSSuYDph5dulMkxeYZQpz5ZBqayucUQGS8rvDbvuwUmCkQtINAzTnDVK2+G0
	 /U0fHYc5xbg5a2hvE625sC6D/U3KCGiGmNvySEoRhChNKEdy3Wwa62DiNmH4BshJ6I4Go
	 KiYs+b8HxZxcEOginKY28drDMVd4w41XhZi24YxgarzdrA7J6Oi0r9DsVQ3ml3rjiin7z
	 rUnbfKpaHeJMd5XX+4UpOokDeK6wqRHBIgdtx5OyP+gipTZaR7clrKlnYJLjHboMqAA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796435369;
	h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=MHDKI/XgS/pZ9U6kkYj2QJwnwc1p0BBIwO72TtXES4M=;
	b=nMh4HINwx/bQxuzzv7nCs4YJLAu5TZ+CenC875JISmw2YAUVPVMqu2OS6e2FGgCMiqhl
	 wGp0nUupRaI+jhahww0NKYyDPAAQgTpcacM8pxqiGKm2Ya28Di5ou+pmP2u0q2TxgKbR+
	 RCUQwIKMYQWgrTBr2uvI5Q8vO2XP068GU4osyl9IVxO0NxYe95f/cS+uKugtTdKg3yB4C
	 jMDK8euMQmOL2gq5O8gQ/DsUSLLeP7+JrTlQMrlDxCqzr475qDiYr3WUxt8we2iJr7mgC
	 22U6UEYZox8A3CdIODiF1m6UfKH/W2kMC1ED9AyDXKFhuXbG28mS512+C7Na07dtP8Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 25D2B1F00A06;
	Sat,  5 Dec 2026 01:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796435368;
	bh=MHDKI/XgS/pZ9U6kkYj2QJwnwc1p0BBIwO72TtXES4M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:Reply-To;
	b=KmhLyUfzs6jL/sQGm25XASZz8y4oPo38sEo8DwrDr92a1s2TrXTX2yspHrUVhGb4O
	 cKhQjmV1ljfbpcW+JBewq3JaRFOitOQJz7BFYyA3YblKf8pqc3eY4LAO3BzCbiWxex
	 9YYXnfrycgVhYylXXMOlxdthHVF+f85uvTloc8WA6KjUmemDg3R/oZpMSjNt6Pl1zM
	 CupWbNl8Fy6rdkc576eivsJO/7m11v8oW4p6EwtNJUetuMT5jF18Uwr0OonP8PWeYL
	 ymMdRVBidp22wnRJpf2XapTld9a38zcHm/pX/Zvn3HPX6GTKXHCdmP3Hev1B9z1cOc
	 Q89pC8Z0ak99w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A761650116;
	Sat,  5 Dec 2026 01:49:27 +0000 (UTC)
From: Ilia Snezhkov via B4 Relay <devnull+iasnezhkov.gmail.com@kernel.org>
To: matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: rva333@protonmail.com, amergnat@baylibre.com, me@adomerle.pw, 
 devicetree@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, phone-devel@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/3] dt-bindings: soc: mediatek: pwrap: Add compatible
 for MT6789
Date: Sat, 05 Dec 2026 01:49:27 +0000
Message-Id: <20261205014926.58916-2-iasnezhkov@gmail.com>
In-Reply-To: <20261205014926.58916-1-iasnezhkov@gmail.com>
References: <20261205014926.58916-1-iasnezhkov@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796435366; l=1081;
 i=iasnezhkov@gmail.com; s=mindone2026; h=from:subject:message-id;
 bh=mzZuQKgopXb9XWY7CfUrLZ0m/v+qKvyLpzeS71cpaLo=;
 b=U76Gxzc2uJotkJc4gBMO5BhNjXJaPMK05ounbs25oHsB3SNuBIWlYoVYQSQvAwh3Yg4Nbl8Jb
 Drz6IyorpZQCrjQGABdBaLMdXfmO9kvjOhk91t00Pz1oRiE+nUvUZva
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
Changes since v5:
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


