Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639935;
	b=oNfjq03l85ZphDMJJWvtARV1ftaQxNvKkZcYkh57yWUrRIDATrnS4EQekgCmcvWAsJet
	 fMyx2tqv+ktsNEXa8azBgxcZXQ3Bxlo7iMXCwbS32q+SAFBx/ZqgFVBjRyxUgeUAiuOS/
	 8rvL+pScJfjG8vlkJt1CkcswIo+CvQmHG5b7f2Z4d+geug3x9Fyu/jqdnYFcEXjIXSBU2
	 OyqE/3JKyQYlyi6+PWtaX6pOvQ94nvyazsr/5uQy8XhImc/Ckg7EKXfCaH1bGLx/9K2HS
	 nUp79rdRGmqZ/TB2wbgFlZ0/dnokc1wwbYec4ipu892OQi2Ce3VqBpitgBZJKAxKYkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
	b=BHCFXqj3fhSxzf80Sr+hvLIQDK3UNuTUTgPjgQP8oop7Gz+S5Pl0b2F5qC+g8V4Mut5f
	 eUWd23wR8+LEu63TyNNqEYun6LCr6WsiLcZ0zxVEpIDChDH/uVElTedHsTXMX6waxFK0J
	 YMlfkfC9iDeJTNwCVkk2DNtzKmRl1ia2ZWI0kGf/ancbsKzw11XkIuXffGXRWrQbHDPOg
	 01F9HjviXDQqWQ4FjPzkBWwcMjDniWyJa4R5pQa0AZM3sDpABmF0El4Am6pOPDyXavkPU
	 IqM9xKFY2JMCeu7UT18o3P+7PfnVR2M7jruZT08VyI4AfTMxwODF1FcZq80jNrcPseA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AseNZ3+D;
	arc=none smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A04606A31F
	for <phone-devel@vger.kernel.org>; Mon,  7 Dec 2026 10:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A04606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AseNZ3+D
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3b016e664e2so10347671fa.2
        for <phone-devel@vger.kernel.org>; Mon, 07 Dec 2026 02:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639933; x=1797244733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=AseNZ3+DPx4bOMgXkL9oIn6vw/NbsC1atwwDqd3ZUvnVvTptVEd1pxI4p1a6ASMzna
         vgizOn6x+F05kLac/suIrLh+by/mIUAKHvctMg0GnvEeBWfGcVEDDneNO4PGyAzhVZb7
         27p3OB91kKoTlleYNZLE6U5B8fZN1t8jsEZOyGUhafDqPTeuZOPUFST3vsjGGXWLeZxf
         /xEnk+0CrjzKHetQUOJTX85wq1kuXQgeP0vDp0AtSrze3nVgIIAwOPkjlmalt4EuxKFb
         dqCBDANqdVD/Zms7Pki2ipmuA8UI0qgJkt+3z58ms2ir1UXnh2HlDkDLlbCPA2A/mmon
         qlfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639933; x=1797244733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=IdtIhCE6fTnf00iol3AQXqv3lr/SyYceJlTus4u3OGaBgdl7F93h3sqY3QyECMqOLa
         NEu+W5f9MKL0tcnwPMLP145d7zoxEHLlej5TVyWIIpmY8uPthsCzKnonozrv88ZjA/z0
         x2yNU56IICsBsrQW60w5cWwAT67vKUYl/+pcWZXhXz8Y2EyMI4OABYu1AnvVHFmvLWwK
         45pZ3ByuHICC3xMl9mPdwR+N+diOO/bHjekd24BEXBpsFORoB1Wcjyq+H++ujicXy9HW
         6YidrsHg/Yc0KgibCxBzgPsoCjhJjSlyz/SBJjG/Xe6lkucvX8D4Go0nPpxq+uzJsoBS
         8VhA==
X-Forwarded-Encrypted: i=1; AL+hErHE9LKMK9tiRL1FdwfuP/Du0BTmxYOVcGAKDVBzUSHonO8f8VlI7hWzDxpV4EaJ8eGpBVZGDMZbZ6CUYw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGDCu9u17kmcSZohCEndwQLM0r1hKnbIaCb0ETwkQ9w97CwLb1v
	LWmvKrdKk9jv90zJEmDwyxUH/K6gWCkq4LKTghu7YdlAPuC3NdQK2xLLSCnsdSC6
X-Gm-Gg: AZFdTZdFyAegVJOjmq6R57lM+hrzyfyPgHCwgNQnGXTqVbs6hK1r2N902xWfqzWokMd
	+fZ3ofaLwY1rGvwD7UANjVJmtpFyBWQEZupYTxvw9xJRLUe/Y2mzdfyUHb66+5Hnzt71czVPJf8
	P3LGnzy/LJiPk7I+UlIbCRomMk5Ch0H+tC55dk+gX5lfSw7y4I4GgI3OVq7neHMmXdzhu6fzB5F
	zM86Wrq3ihxWKl4Kro4Blj+9JDR3u/wufM01i/FEhV1WfOp0vAHoK+PEPGkrCZXYscbEx/e6WJd
	3/zOJsEPFSXSjkDMpb8rsG+zJVzi7Aw4W63UujCgr7uWSkdIJTLIgWxRnE5BqcyU6892eT0X5Dn
	gNHlU9zVgFY7oHczziEbvJLnihoyBhcbe3Vq+ISvUUM0+TtoUfMfgS/JQtSeEpVQkyoODDffxGM
	mZ8U+wloUCnMeo6xdfFObw6/BhKWdpY7A36yneHF4XhMqseKkEQRn/ugo/5eutBykN8GDpfDk2G
	0P+g0K2i60JVz9u8XSMW0DUt5SZNfXj4nFULSBRDqBaJnp2r4Y+5vq45P9X4GZ5jXrrsl4XDjrv
	KHwLtwGm0rpe2lxUr6daSXwQvsrrHA7v6xYjbz6TyPAX0AThAVAOkpBXKtCR+y8Rb2PzGxOtFBO
	S4YOFwO6kGQdzxCm7DjjVUoTVZpWRf/i0zex4u2tUsT8v53JhXRR588qQuXiUhAmiH6tPhQlttE
	ICBagg8zLoLTwmTH0oAiPON6HlwcD6gbM=
X-Received: by 2002:a2e:a108:0:b0:3ac:e25f:3082 with SMTP id 38308e7fff4ca-3b0044a6e20mr23884541fa.23.1796639932815;
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm36476491fa.12.2026.12.07.02.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v9 03/10] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver
Date: Mon,  7 Dec 2026 12:38:45 +0200
Message-ID: <20261207103845.2548058-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz> <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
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

On Mon, 07 Dec 2026 00:12:54 +0100, David Heidelberg wrote:
> Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver

I tested this on two more PM660 phones, using your codeberg branch from
just before the posting (754bfbc91644). The only difference from this
patch is the old name of the ERM property (qcom,play-rate-us instead of
qcom,drive-period-us). The driver was built out of tree for 7.3, with
devm_kzalloc() in place of devm_kzalloc_obj().

- Xiaomi Redmi Note 5 Pro (whyred), ERM: ILIM reads back 800 mA, the
  first play after boot works, and so do rumble, gain, 10 ms pulses and
  unloading the module while it plays.
- Xiaomi Mi 9 SE (grus), LRA: the same, in both auto-resonance modes.
  Auto-resonance locks within about 30 ms and never sets the error bit,
  and 10 ms and 15 ms pulses work.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Xiaomi Redmi Note 5 Pro ERM, Xiaomi Mi 9 SE LRA)
