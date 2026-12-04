Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420423;
	b=lSCz0t0ycOMA05dWc+iOWucgP5CURId3l8RTHaXBC7Y+YCqo/D55C4N37JfOy/tqgOU+
	 4seGzSa1AWxwMkcLbbjDUy/SXVSbdR5mGq8rAXjtFFVIH2ptWWmkRuUTJfJjyQEfyMYHo
	 ZBc5z84J5t3lSbt31TlblBm4AiJ4K7k/j2ScLyE0anWCmDdcbIwLlN7k/bLPBqmZDO+VN
	 PKmuYoNnhBatCM4OPdcjLkwNzzOLH+7sWJ6pcviFspzPZJUsP+B9sFTYVqtThmNUezAfZ
	 4ANyeD45BVY61alTXKg3CE0LDcZTSEzfwpKJiuhGR8cfmZR4aZbauUsDUMj9wXv6d1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iJCmlebWPwVyIzVljmLGirAgqK/C2odYFMpVrkyvvJk=;
	b=fCACP4xlWHcQ7H9KZ0ziCDPYurfntGjLHHEhhRBFWwyrWJY5UYk+QjD1m3Poo6142RGq
	 UKqRZ4fA3e/8qxBgub6odQK7qUHkwfCGIbMdq/sS9qJtr+ARA5/pJYQOonmADKvTq1aDJ
	 NlG14XCARP8jSEiF10dzdrn3aT8tl+EV5Nkv1HaIvnX1LR1He4g3cP7Ei9kcb5kGyoBvM
	 vq/AFYHcXg71z6SHsp//2YaHArAq2Nf3/fXc6SWe9nPxfyzylk31PpQluPUCl9IkYRqzU
	 W4mCCEzoZJHgg7kkwFT0dM6q5WtNVs3nZkJmf5R2sSZkyuZp6ZDzbGIJKTDbr6qk+3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA4UpeBA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4E0606A6B3;
	Fri,  4 Dec 2026 21:40:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fA4UpeBA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F96D1F00A1C;
	Fri,  4 Dec 2026 21:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420422;
	bh=iJCmlebWPwVyIzVljmLGirAgqK/C2odYFMpVrkyvvJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fA4UpeBAEXg5eexKgWlPGn6MP/hUscoHsQS/fMveHrbzCCgHv+kYbMNAhCWlIslOe
	 g7XhMfFucXwfrx5tS5ukb/K9UX0oAc+1hPY6HGCSKwVS81XhnyasBGwh/eXwODeIIx
	 MjI5D9QtS7KS9jkXDtECMo5/RkMas7gvMA3JscmCZ1voZY0LA+K6I5avvogM/M2Aaz
	 5xB6cZYkgYu6doDtCvBAh48lSxNnGqQneFOVV30sUJkVOrdprDpavpxQN7NoUY1H5Y
	 BK2AKCctCONWl+r01gVGv+wrcS4mHwkhg0TEREvhlIPsfvULulacg5aMWxlO2+rw0P
	 V8mD63af3iueA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	cros-qcom-dts-watchers@chromium.org,
	Luca Weiss <luca.weiss@fairphone.com>
Cc: ~postmarketos/upstreaming@lists.sr.ht,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jasper Korten <jja2000@gmail.com>,
	Federico Amedeo Izzo <federico@izzo.pro>,
	Luca Weiss <luca@lucaweiss.eu>
Subject: Re: [PATCH v2] arm64: dts: qcom: Add Samsung Galaxy Book2 Go
Date: Fri,  4 Dec 2026 15:39:46 -0600
Message-ID: <179642032043.1328189.4499186619039698980.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261112-book2go-v2-1-12691134e34e@fairphone.com>
References: <20261112-book2go-v2-1-12691134e34e@fairphone.com>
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


On Thu, 12 Nov 2026 21:24:55 +0100, Luca Weiss wrote:
> The Samsung Galaxy Book2 Go is a laptop with a Snapdragon 7c+ Gen 3 SoC
> (SC7280).
> 
> Add initial functionality:
> * Display (with backlight, GPU)
> * Touchpad & keyboard (without Fn key mapping support)
> * UFS storage
> * SD card
> * USB Type-A port
> * Modem and mobile data
> * WiFi & Bluetooth
> * ADSP & CDSP bootup
> * Battery fuel gauge
> * Venus/Iris
> * Lid switch
> * RGB LED (Operating status LED)
> * Webcam (USB UVC)
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: Add Samsung Galaxy Book2 Go
      commit: dbb48cd5fa5b0884269da8e1b42b9377c6a11580

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
