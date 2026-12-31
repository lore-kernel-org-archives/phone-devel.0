Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717406;
	b=vsUOoAT2WXJbprHSMXus7gWZg4hT1/4u1fhgwmCWoI1AQRYDqMsXPx+tgPGtcSlOYJE1
	 gV7+RK6E/UScasmMATwN6BYP1gPo8HvGQfsYqu9sBKyYUsan9UgnfyIhrOnfqzvgVBkaT
	 tDCPvv4E9ftTYyCo98IT2yKtAJ1YZmj1K9kCl5BSF6eF2n4v1U+zeinZFdpRSMRBUjsIJ
	 0FZsHpYnn9o5uzaKnC/6bu8jHfrcqUKW0FW76KBc1V1t6rkpbMz0vtndCdv/FdpQeCU0R
	 nt9HQnKh/7mksYA64dE4oT85rUB7SrHljbPP0LDQl+/PTRDMRAVhtHJXlGCVSvrOrNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
	b=P6yCnxqlOk7jTuLIouY1qmjLIVWb8uRiz/f5j6eLJic7Hm8caM0L7O4q/eaj8GcLaLBZ
	 6xyA5Diq3nmbnVbEJi6iPpoQJgspksTYaVMBw8CtxJCo73tHZkiDYxiVodqmNLp/sbuAV
	 dxAnq5ZhdIQr33JQVx5ogJrV5MsnJos1x7WpBoqBWtxeqLhoLJ/BZADN1PBBtyQmxV8Hi
	 bSBeFysdU5JvI6Fa945xbl88kdzogs+Qr4Zl1HYuo02KWh1SlMxnmfGTq2OTF6VlxGuI4
	 PvZwoqzUjSTunujtR4jYWc52fDn9uWV7zAbcs2G82CRs2QVlgy3dQ2O3kG/YvHlYM5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73728606A689
	for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 11:43:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73728606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=SXjkmUxb
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f157907a7dso3021085f8f.2
        for <phone-devel@vger.kernel.org>; Thu, 31 Dec 2026 03:43:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798717405; x=1799322205; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=SXjkmUxbM4LpYO911mUd6I5qYl0C/Xy0sfixaiy39hdYXH7mXzn0za731z+Qy+50dw
         1p/6B7Ew3YRVs9ENz5nC1R03drEwOlTQB+/kJqCpjB+NpYIu8ayk52KILGazMIo6We6s
         l3VH9yeZq9cW/FGYp4HJYRi0bojOelQX1AFdQ2xRhU8NOYk1HJdvGP8yZZHAQnkxzG4b
         xZGeEr12HnzPJFHffz+82cY352Wgz41EaOWGPtND8ZNrR/TiSI1JUaa2MMxU1VMl7D8D
         KugZFzg8JdkUV/9pAXjRbAouB0bvylHHy4Hzx0aNSEQrTzZ1gm7XDmwTOVMlE5blOO7+
         WthQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717405; x=1799322205;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4U2G9E1fMFU521fa41NcpVhji2CdQ26zxFqVrSMG9sI=;
        b=Z6UtAEyg+i1f4Mk7++rp+McPuJ+hHXtxrEtP4hn4aPgYGWfmfljsI8Ws1/3s7egEEE
         ensf+KgCMznWJc6Mnrk5arfncXS9gyfYbr8w9PSGgUUHJlieCf4UeXLT8SEivF2WJlxD
         0hXNNph7VSEAozsqaN/hmS1SHiObR2Fl2dpjWKZtUawL8a15QjgJ/0UbTYn+HWWKgDz9
         kHlWiUhl7penrSMfLPcGh+LADz6H2JAQTmwh4VlO4Fg+KTDZoyQC0RZXzBpDRPLrdmd9
         qPVE2yZVFduUoRFqMt9PWVakBpeLjkqAga1Ubxe5iOcesfiHq3XUQdH6M8ApwIc0RexH
         IzKA==
X-Forwarded-Encrypted: i=1; AL+hErEgm1rmZ0pWCD8GUmJJMTs6DqnEiG60K3UsFGjXQnm/Ti3YfZueSWOxI96DJ6V2WkXFd+Ck2nSwydxhyQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH02b5CYEUZ+7Lx/AC4lgyWFgneCkvsACj+lK5zNo0Wn/nOaLe7
	U8lenkQ6x/XfsxL5ZEjYdjtT6WvYeTtJgcm3PABLDQUqouDXtN7WaWmFCYEL7SC8ynI=
X-Gm-Gg: AZFdTZddgI51rqzVRuF/Alhna7bICH+xk4lgC1zIhOe2n+hLAAtu2xUfXhrNT8q4HJv
	OtAArMM7Our/HfXeh+DTooTVZNloRoOB8PEGcI+ltC2F3FSEKJsWyTONFcJS3RW/M34lOAb6zsL
	GqpihulLVFQdD5/L8wEknZYrhf1/2/FQJZyz8tgDrVHNvHvmt89M0fQ1Crz2F3z9IP1Bc+1D+QG
	Q66fMpYzGH1u7NfbWQb3QUHIicPK8GhF+EJ/QAKSHjJVJZHjF7zssvu7k9yqXMu/CSXYEiJ58sh
	ENYKpq7UOHVx+OZLeMUXa+9yVlmjfcIZ7OH5Xw6tU2CTegBTE0PUkFHYzBSGZOFVSE169yGlwr9
	h6wtdPVMnBUVygxO5J58fmIKpyjcQZu4jFq1d7hYepX7/nGED1drUqFpJqbVAmVtyflL1UarwAn
	2qeIjNDJ4kqtnvGnMjWdIUJ8zgWj1cuIV5CDP7kRQDHbjGQQcgVE6D3iXkp2ntICzN29CsyDdMr
	4AMh2PIEPZlL9P1TpxRwdRCGpW38m7uWjbGhrvGXYqWvWOgRyG1WEe8A4m4u9yGkNJOS3a0NJ2h
	89LjJt1BJUmrQgz6Ew8t25EuPXGrEqltvY6Fyoj4APWVZZUVs2faQTZubpRT
X-Received: by 2002:a05:600c:6287:b0:4bc:c059:a342 with SMTP id 5b1f17b1804b1-4bdcf891a69mr439975125e9.9.1798717404861;
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Received: from [192.168.0.167] ([51.37.66.79])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm932738715e9.5.2026.12.31.03.43.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:43:24 -0800 (PST)
Message-ID: <038583b6-205c-422d-825f-ec0ab87c718d@linaro.org>
Date: Thu, 31 Dec 2026 11:43:23 +0000
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 7/9] media: qcom: camss: Add MSM8952 resources
To: muzafferkadir@mainlining.org, Loic Poulain
 <loic.poulain@oss.qualcomm.com>, Robert Foss <rfoss@kernel.org>,
 Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
 phone-devel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261222-msm8952-camss-support-v1-0-a709c141d393@mainlining.org>
 <a1-mAltRnWVtRKze4vitepDv9MYP8mDmNYgj7GiirANMcxPAtq3XNU_SibMhsj0ctOvQdSR-UJGVt7KNXAkoIw==@protonmail.internalid>
 <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261222-msm8952-camss-support-v1-7-a709c141d393@mainlining.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 22/12/2026 08:16, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> This commit describes the hardware layout for the MSM8952
> for the following hardware blocks:
> 
> - 2 x VFE, 3 RDI per VFE
> - 3 x CSID
> - 2 x CSI PHY
> 
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
> ---
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
