Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611994;
	b=pYpGCrldG0Hp+bpwBqUE37RwtmIMSZcro/+uZiLdduVIjP22hytItNJ9vAgSJyIE04Rm
	 37ZBkZacylaIWB2e1/qVUjPPF28kjNWOctpLZ/jc2fVD0v/BSIm6y8zVTe+65gEnmSL9z
	 XnGzgA/EXaxV50pW1pZpAfeeggQocQtj5mYBlU2w2wrOikSHN2m7p6ihGoiav3Jr16CMd
	 9vwef5ozromednDHOEN1ivx+WS9sdhoctc6Z62hFgTaa26qKGPC4vmmDrON5KkJZPA2ev
	 bE/aFsnHw/vjTdD9ZIc2k7LxBPrR/EQjdJgt2hNfH0bwSY559Y7hQVakt9Ej08j/nhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611994;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
	b=SW71BFi2IoQ1a0zpq3yZWaVlDbo+B/qcZPKqO6pTVzSTwYBEtIIH9zvUNA2EVu+W+BRZ
	 3oN7mMPI1i1loTUx9P4wmOUVua4Oqak6LYSV+2883GQdOO1TcaOKXF8e5jnTAuisoNM7/
	 WsOKiwmdLBrVFNhIy5Rc6w2mQkvgipDjErr23asAmvnUL82KDMjHL50s+dAKt+2IKFsB8
	 EKc7Mtut4Wq4evd8mZh4Q9X2Gtd7SPNaCc/ZzEgZI1CgmEiOJdNzPj9YwVLOMFySlg2vn
	 RXQ0ZKusZnuGmC2Hv86LbbMrPz6ieQSMHBVzv3g7IeGlFrIP0o/xkb7INYuVIBawgRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fairphone.com;
	spf=pass smtp.mailfrom=fairphone.com;
	dkim=pass header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TUnw81Ib;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92F16606A33E
	for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 16:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92F16606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fairphone.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fairphone.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fairphone.com header.i=@fairphone.com header.a=rsa-sha256 header.s=fair header.b=TUnw81Ib
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c598e30a5a8so46388266b.2
        for <phone-devel@vger.kernel.org>; Fri, 18 Dec 2026 08:39:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=fairphone.com; s=fair; t=1797611992; x=1798216792; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
        b=TUnw81Ib1h+qXzxWe1jSxTwxUOSlCbGx/OhrN+pVjqNl2XiWJ5bYbaLa9q/j+2fI0n
         WLxXC6uRP0uOpEpqTzLOcQ5X+zhqAtESGArZZxjVQpdH8JgP4j5gn82RRpQSVCV5y6A8
         F1up9Db7/1kaOBuT/1vObbgujt+iUlVo8PiWTnDs2y1YkVvBuX+GezKlcSDVwW0H0AC+
         yjIrKDoh+sebEtKbHLVWJX4pVG1KqF9EtiIErXh/j+ISSLSYR3eUbN3OErtiY9Y5TFxD
         beBfM9VchetXkhFYmHXt4l/TPuffqAXEFBIS3befcYNvsV5oJJv4RNbDyXA/RJmascrT
         doYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611992; x=1798216792;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a14rZR1qXkOOq2dk2gKkwau5Xfyew0o9fUSrDe1UlUk=;
        b=xYNYNClVqAPOrCc4ERQsfE5xhUTj2Ha9DF/fP6i12AXeaPVE0fwM6GbTeqvZyOrRmP
         rw59aMBdwyRP+mIqgshw+zejtNk56zt+DhIT9bRDNyYUcD58AhgZ8pxtqNWFSWu9JSzy
         zPaRnqp8ggjmto7O9EryeTc7T/hZj9ADaREnOqFZyiS3VD+tEPchHDAIuzERl/zayxDS
         UGlHnPu+XPy0afQgE4oy0KB3x8sPv6MDbK1p+vVCjvcT/ATDFVIGPgwMdWzfxm04pAXr
         2j4jJUlgVnwQRXtciSz84QnBjf1dhxTt+VnitVG8tVQIa1mT5l9ybYZgasxnzNNrNBqh
         0/SQ==
X-Forwarded-Encrypted: i=1; AL+hErHxhN9AWF3hhOwalRs8QJu1AeVeDORS7492sr24J8Fhn/wpbkQaeE6OclPunHjZI4IGVZFHjdCS+9bFCg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHuqIkuMC+O+H4VAc3y0t167zTDxPD+nVVSYt1QAJs1c150snvh
	4lysacuh6ZliTJzmlAcEkCwKrkT/jQJ/SKRouyA8DQ+GaSFqVoH0VhdAKuQ8rbbAdYs=
X-Gm-Gg: AZFdTZdl4o5wLDGPvamHoP9WEv/xjKP2onCnTaj4//P+AYq9h+ueuhhU5ap7VqK4ppl
	tCSpF76ciDFQ4yzmqgSpQD2EiAGO6AUHn1NV5OPp3w+F1Wk0rQmrOer+QQ5cKi4psJ+aYYLmPj9
	8O6oS6VWdRPdojs8M0icxrSXa3sYR4wqR4EAuG3jq2ZlEVU7zxUebLzYtf7AIbnSrZw5buZWjq7
	BfbjBdjOi1mej6yRUis+VUC4UVnht59G4AFOS9sYp/YMdZboZJx6E9ijZ+LIxQHujf1oWtmP8jk
	y503el/520SxabG4dHQy9ejx6m6C/yeixnYRLvdsl6gHACTBczFVRtFvnsBa174jc0f3YYjTGud
	8clYE8JZR6fLpNVoyCJfcq+8GJ9PskSDPNT3fnU1ADrcRzlBn70XS7/dOiC161ZvcQJZTLYPY85
	7iyI9i6+7mKEyPgbhN/bx472xIJm79rUg//g0aKdl1i4BjWjjM2WgXfSkaRTY4uppCwIXD7QHwY
	UIIgay8z2ZLqXLZq5fZXXsFQQzP9DebH2aBXjIB5bq6KmSKy5Z/DN4igCRNPl+0qtStPiBnd6JF
	O5ojaLz9sXy8/KIyjvJX0Gv+Ap6UEzpLrECD7RSwEKtZuoaAOJgFsHf+5afflqLku8x3K8UTK1D
	nJK0XCVXq66uG5EznKv+wStrP6axQ
X-Received: by 2002:a17:907:2d26:b0:c33:ca5e:8ddb with SMTP id a640c23a62f3a-c56a35bfe27mr433025966b.28.1797611991996;
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
Received: from [172.16.220.101] (144-178-202-138.static.ef-service.nl. [144.178.202.138])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f122e1sm273991466b.83.2026.12.18.08.39.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:39:51 -0800 (PST)
From: Luca Weiss <luca.weiss@fairphone.com>
Date: Fri, 18 Dec 2026 17:39:40 +0100
Subject: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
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
Message-Id: <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
In-Reply-To: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev, 
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797611989; l=1021;
 i=luca.weiss@fairphone.com; s=20250611; h=from:subject:message-id;
 bh=OHIEN6dGdrq60E+yQElIjU75pcOY3kq1OLACBGPV4ok=;
 b=zrcxvVU2LPo6ajnM2ir67LfveYIEN6hjfVIXsjILgJN6W2RxBHz7TkM/EffDDScCqM4DFLoDI
 K1T7OjZw1KIAg7TdxDgACi74bQRv1+VSWK8Y1QTDJAQvMdhDXqKu9w/
X-Developer-Key: i=luca.weiss@fairphone.com; a=ed25519;
 pk=O1aw+AAust5lEmgrNJ1Bs7PTY0fEsJm+mdkjExA69q8=

Add a node for the DIV_CLK1 block found on the PMK8350. This clock
output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
function 2).

Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
---
 arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
index 565752af2204..b846af3f5ec3 100644
--- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
+++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
@@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
 			status = "disabled";
 		};
 
+		pmk8350_clkdiv1: clock-controller@5e00 {
+			compatible = "qcom,spmi-clkdiv";
+			reg = <0x5e00>;
+			#clock-cells = <1>;
+			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
+			clock-names = "xo";
+			qcom,num-clkdivs = <1>;
+			status = "disabled";
+		};
+
 		pmk8350_rtc: rtc@6100 {
 			compatible = "qcom,pmk8350-rtc";
 			reg = <0x6100>, <0x6200>;

-- 
2.56.1

