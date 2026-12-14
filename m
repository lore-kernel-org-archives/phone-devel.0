Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214220;
	b=MpFgH7+4D0nj/V5Bkq87/iI1J8+gMrQf+s4wFxlTGrMhTcrCVMbsXScaK8h+CfSCTD/4
	 hi0XStduw4jmUqmOUhyuGHN1RXQ7vD8I7k/I+GFIiv9uA2IYGTRgdeEQbJu7GI7JSjSgv
	 /AfX+Bv27+gk89OmsCVdu1NHXugkmCQurTkLCntZHvglZEpVMLR3WiFpGlfurVekstsie
	 u2Qporonll9e80cc1ojH9mht0+Pi0VYHuC+p42X60ADZ9dtSiZKGOio/b5navb+UtzRxH
	 kybXlfUbG3kdht5sJjMx/Ug8NyxBlo1HMJNyaH8+r1fArAtrh7ZLaRZTU50LOvhWdZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
	b=wfBQg9g/y1PeG37sUR+AYe/tV408exTwhsBDP4AG7qBc2Ts+NyGEP9JCrTQcBF3/VCLO
	 baSU2AAmMYxOuF76foR1vtrVERPKp67UDEYpd5g/wYGTznuwVCIybArZAo8tZGrcYKjOC
	 dYaXphuhEHFBRo0Z0Q3lpKj3JGJW+/ngBHPHxIbGyQOggAt4rxhoCqhFxMZ3lIgnOqqvS
	 b0e75zmafvJx7ZWVMtF9+zlvkpgxB8Ti8nQ36L2c/ghZrq9XJJtJ6umHhmfqB8BtZP+cT
	 Lqgk7bXjGxJcuPDe1EApspS1GpJJ6BsxBOF+pxxF7zVKzoXM2bdB17CRK6oQ3cG5eUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw;
	arc=none smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76194606A330
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76194606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-4ada9579947so1713236fac.1
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214219; x=1797819019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=T7O0VFEw9MP/B9gXCHz83gTrZ886TR0Ach1NMz1egjup5Exte1v8HZEtyCSmAo17wi
         SAfSdGroymMTDX9w+/PD6hcB/QfqifvyTHn5PixQvY+SWSTzzS71vaTfZaaYKoWtvxYE
         qGKRqt0M/hk17qvFgZzWOs8eaNt0ayfQhEbaciiUAgR8j7/DpuYGxQha5vZP54cGYiEV
         vIGnSBStVlBEMSsS3zUJVcVERktKzSVK/VU6Rgz1C2DFUV8sc7J3lfqgY0jrCPblkYzu
         rxOVQA5TFMjJVRt9SJf5jfR22RzvdoPA8I/b14bHG9Ti6JTEPeM53egN316DgYhawND0
         e9Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214219; x=1797819019;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=eHQiLRFUuKtO4ifBSq9wnZqYUYONXRWK78W91Sy2Fx4EPuS9n7ZTR7hla/0ug1vi4p
         tpyqYpb4qwTLLY5OekNKPz7B4unu8TrWIZAzYkv1LhmKrPcRrTerup1Zc/8LPSD/EVfL
         nSFTk+vmdyBIRHond/WkljhIryrHdI0KVxnm7LCADmHSHeyQU5Gs2EL4hrLjQKfSf5xW
         rxTa14WGHyjhRnajhL+tvnlgynqRi2lN5iis/ZNbAF0DUH+4YveOj7spfNLbx6ZOakMr
         cJ9EKE4EbwF/BxM2ReL3p4ZXBVJeEIZXw7yIdDBn9NHqwWTOjnZev9woXaoMDWM2YC5a
         N5rw==
X-Forwarded-Encrypted: i=1; AL+hErEIf/Ud1/E/NK/DGRtl0IaGFfWzkt1+Lu8N9xM5n0RJDS/Pt3Q/t/2IxSPPshRPyuaU2Ie/+hhbp5G/jw==@vger.kernel.org
X-Gm-Message-State: APuU4Z96Cm0pCqDfTauaW5trL6qCwafnQsl9U+2ZEcSbSELQnKt76Fy/
	Me5DJBBN+iYgoTafTVN7uIn7x0Hn+v6f509ZSGWB3npV1XcEe8FE3jQe
X-Gm-Gg: AZFdTZc7tQMx3okcPaiXAkSy2cFja0cno7iLsvuUCtX8Ema8U/SCoRoVmZX8824ATpe
	rt7OslZOuhuHUiTSmKv2H++OUqk5Q6M7EFhYojz7730a0JBmsiYEp7BTPg+pqNUh/0WQey32kbA
	Dva8VlVTrNfa43umMMScyAr4TfHocNBrjefmceQ9jJ9X2HcwBGxxNZY3V+duQFMkbV8bDYw7YGL
	yj5G/vIMCeJFc88FjSvCINEN1Ox8Kar9aeDeNv3S+/fQpm6nCVc4V5f4XuSwqOjgzI4zNqgGN1N
	6LNJa+oJm7hGkgA/Jq6zZHtsTsHjC2LSqa2bcbWE9Dph9Rmber0Qwkqf02y9SZDst762/I35D9k
	mwh2PHPjIE6hZhhIktcBf5jjicqr1lWIxkZHMgSAvDj5KQZ7B1xBRSBlYtFTK200j20OveTuki4
	Gnl/+V/aN6EkRNGZ9r/NGTtVkMcsth2G5C83TG+sk08fVCd0JO3h5yBQBZKcnPoPDGczHFTGntA
	au43rZgm7ZizG6tK/53HBkhg+IvhhDT4Gmb51cykhrdHcU9MaJcuMebsRhQ3UzOLCm2pw8IXbNR
	t2mJJ7PwSTmiH7wYsbwvFk6/Xn+48fNshsnH0Ccs3e4mQLZDdSDLmK1sfpyLg0IW/zbi9hcJn00
	549dTPkcj7NRqL8BKqYMxsvdqVUY9O9yU6apxtxv/H6vcbr7GTDI=
X-Received: by 2002:a05:6870:2c8f:b0:494:988d:1a50 with SMTP id 586e51a60fabf-4fef42e3e7cmr4594574fac.30.1797214219512;
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5ba8c856sm3928046fac.14.2026.12.13.18.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Krishna Manikandan <quic_mkrishn@quicinc.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	David Heidelberg <david@ixit.cz>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v9 3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
Date: Sun, 13 Dec 2026 21:10:15 -0500
Message-ID: <20261214021015.2367509-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org> <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
      commit: 7045c2c5d3eb

Best regards,
Jassi
