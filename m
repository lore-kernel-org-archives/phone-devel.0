Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=121.127.44.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796326742;
	b=Qyqqzg8Cwq/OZMnCeBp56ddamVAnPUJ+lnXV4+xGxGk/lZNrh9RgK2PLfH7yXaWQlqXh
	 vErpELa9rwF01YquB56faW3mNl6sgtdBCwaXRfO1qLAcK2pFQoxqortsE4doarHcrDLl2
	 zf8Vt0CT+aBCF4BCa/dKqDvr+wTc+Xg1idkCKN3xnBs/dyKpAz+Zexcewf9t4ugGopU5B
	 PoFK4FPfV8zLNdcwuCfqkoDwafl+bnxmJ/bv4o0ijkpD8kHZksNYcquca2vuWu4OB+HMY
	 awrxTeM03U74uFLiABeP/k6AhQl6uERzAX30PLPNBELSInqZeAZDiO6Q7nsdxBf6nmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796326742;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:CFBL-Feedback-ID:
	 CFBL-Address:X-Forward-Email-ID:X-Forward-Email-Sender:
	 X-Forward-Email-Version:X-Forward-Email-Website:X-Complaints-To:
	 X-Report-Abuse:X-Report-Abuse-To:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=fVgxp67Oxn2zON+yZYfyGCOx2CHAmbRX0EOhXZyMAzA=;
	b=nJtYReBuQtlgYsCwdfCaSNAxck8U4mRH6pFjP8f9FUj0+GyTYUiU679ESxtSlU9NZP3S
	 NI5D5sZtQXd86zo3ydUVlHskKebp8XpKcmrqM2Po8DwR9VGwSyKTV2QeCPx8OgyUBqC+S
	 Nc7E0k1nZqcMG12kKVChR9bWYUV9n9WAPseUoLNBfz4y7kEIQ5y2F2bsYNjPP5aSEQYFr
	 xnF2wAipIuhNvZMjUiaeCzhVit4alcNosG66Ch+aiMd++nVhhgkhYwB8vc7boqIO7XB18
	 xJfnGbghVc+m3Tx7nH4ccDMRg3Hsd91BlbDNKt4NvU9rcEPklWM7g4C0w3lMNfu705g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lineageos.org;
	spf=pass smtp.mailfrom=fe-bounces.lineageos.org;
	dkim=pass header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=pkwUvH2V;
	dkim=pass header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=USsGN0W2;
	arc=none smtp.remote-ip=121.127.44.73
Received: from smtp.forwardemail.net (smtp.forwardemail.net [121.127.44.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6803060A3827
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 19:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6803060A3827
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lineageos.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fe-bounces.lineageos.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lineageos.org header.i=@lineageos.org header.a=rsa-sha256 header.s=fe-2eefaa527c header.b=pkwUvH2V;
	dkim=pass (1024-bit key, unprotected) header.d=forwardemail.net header.i=@forwardemail.net header.a=rsa-sha256 header.s=default header.b=USsGN0W2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lineageos.org;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=fe-2eefaa527c;
 t=1796326735; bh=fVgxp67Oxn2zON+yZYfyGCOx2CHAmbRX0EOhXZyMAzA=;
 b=pkwUvH2Vsm+UM70f/yvqxmbfhSjCfSdZU4jWZal+JMRGjENattXCTNsEn92q16ym426V2NrMD
 JgYWwuKKkMDUwFKYBETqtFAfCczQPT3SWXlYHTAq+JNSJoW7q+L65eSaa51M0ajl0HQQxodn6EQ
 9B7KQInJKNjQbipYqxwXD2c=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=forwardemail.net;
 h=Content-Transfer-Encoding: MIME-Version: Message-ID: Date: Subject: Cc:
 To: From: CFBL-Address: CFBL-Feedback-ID; q=dns/txt; s=default;
 t=1796326735; bh=fVgxp67Oxn2zON+yZYfyGCOx2CHAmbRX0EOhXZyMAzA=;
 b=USsGN0W2YkUK1xMPbn7obW0UnD7phir8ptgrZnmVrLfX8KMoEOz3r5JMsL7QUg6NerQvZk1Fa
 UjQmgOvXDzoXNc3+3cKsfsR931A21A5DRNt5flqhXkXvsdYH60DvWNsWaeKKYIpPVmmXiRuLGVG
 E2azrt5X1sFDKwgHdR0FHOc=
CFBL-Feedback-ID: 6b11c54eee74d5a95bc02f23:f5f62bd6a9ee61428cc923cce34b9956
CFBL-Address: abuse@forwardemail.net; report=arf
X-Forward-Email-ID: 6b11c54eee74d5a95bc02f23
X-Forward-Email-Sender: rfc822; tturner@lineageos.org,
 smtp.forwardemail.net, 121.127.44.73
X-Forward-Email-Version: 2.19.47
X-Forward-Email-Website: https://forwardemail.net
X-Complaints-To: abuse@forwardemail.net
X-Report-Abuse: abuse@forwardemail.net
X-Report-Abuse-To: abuse@forwardemail.net
From: Thomas Turner <tturner@lineageos.org>
To: semen.protsenko@linaro.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tturner@lineageos.org,
	alexey.klimov@linaro.org,
	phone-devel@vger.kernel.org
Subject: [PATCH] arm64: dts: exynos850-a217f: Move ramoops past the debug snapshot header
Date: Thu,  3 Dec 2026 19:38:48 +0000
Message-ID: <20261203193848.2516002-1-tturner@lineageos.org>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The ramoops region at 0xf0000000 was coming back empty after a reset,
as S-Boot keeps its debug snapshot header there and reinitialises that
memory on every boot.

The vendor kernel places its kernel log area right after the header, at
0xf0010000, and that range is preserved across resets, so move the
ramoops region there.

Fixes: 3836879a69ff ("arm64: dts: exynos: Add initial support for Samsung Galaxy A21s (SM-A217F)")
Signed-off-by: Thomas Turner <tturner@lineageos.org>
---
 arch/arm64/boot/dts/exynos/exynos850-a217f.dts | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/exynos/exynos850-a217f.dts b/arch/arm64/boot/dts/exynos/exynos850-a217f.dts
index b5b66c015e1e..774995e66034 100644
--- a/arch/arm64/boot/dts/exynos/exynos850-a217f.dts
+++ b/arch/arm64/boot/dts/exynos/exynos850-a217f.dts
@@ -86,9 +86,9 @@ reserved-memory {
 		#address-cells = <2>;
 		#size-cells = <1>;
 
-		ramoops@f0000000 {
+		ramoops@f0010000 {
 			compatible = "ramoops";
-			reg = <0x0 0xf0000000 0x200000>;
+			reg = <0x0 0xf0010000 0x200000>;
 			record-size = <0x20000>;
 			console-size = <0x20000>;
 			ftrace-size = <0x100000>;
-- 
2.47.3

