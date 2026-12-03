Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305097;
	b=ukzUAwQEynBoRLeRCpqNI2IpZ8W4VHIz3fX0YpPC6vk8f+KUvi8XclkLOwm39Te6HHx6
	 Ce2EuGe6y1alGfcTuPCnc/jHyNazdC0pGMK+Z1Jl9SdWHYvCwpgy7XjVr7Znwv78/QZwq
	 25KMDzdn2rbXnYa1AkxUQGw/Ot9poDfLQIKnkyQ3NS5RYos6abeoOd2iFDESBzjx4B1EO
	 4cZ5gCR/o172L6yp6gVSW8Tr3A48ySprWHIMO7Zb0o42BZELJN+kwKbBAg6s4Wnq280cT
	 bBqlGbKDWGl6lFUeNBg+qI53yuNYoleJca8EXKTbWsDiVBDcjwwfkYKQ+0VJlI+/nyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
	b=VtnXEXmP5e5906K/U1+EcGO1DNcAro8TdtmedIjvwk/cRFQu1uYH4W2r1nqXXoYzkSFP
	 BmWRyQCAvqk6Pl4lqsNMUW0sJcoTWBy8fU9TDoe8NwDEykF1iOyEbyrDVr9qN+Gqkb6NI
	 HV+G13kQjPpYqhwJNTRrLOhBDocPfTYsphhoS6uy2vlvDvYZI/uFUXxKPrSf/bNtXOPeQ
	 7FFTL6QY8v6aXMFqdujNVoXwcjxzcmJpmVT4IslOjKvqOUua56LfVF4PTYhKqPkF0b9f6
	 By03BaBvVxxh94Zon2fxy4KN5u9f5x9hTNNNw5K8CyP70vhmQ7yIUx8g5T5b2MJAsBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlv0N4OG;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CA90606A32C
	for <phone-devel@vger.kernel.org>; Thu,  3 Dec 2026 13:38:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CA90606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zlv0N4OG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso24280805e9.2
        for <phone-devel@vger.kernel.org>; Thu, 03 Dec 2026 05:38:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796305095; x=1796909895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
        b=zlv0N4OGQE5qeRAFJOq3M1aV3f4y1H1JfPIbijUVHiBiuWluPDHd9pHqNGwK2Jn+Z+
         GeWmYcyoGXy9kErwxKA6KqVOx8neyx8vyhw+nniA3TmGUreyWvHzn5wQlS1LSF8S3q8h
         ssm88LU2EchDnIMPZaoPe7WJouPsqwaTSlwAYy020W/nrf18JaKu9I07XjmF0cBjOW1d
         l//AqLvaj4Dbmq5QtJ73TJI0+XA4cLTkv6WfYU+c2XHfEAssJlb4kNE9Kn8+iy0KhCcb
         4wDYV03Z2QMILch1Pga97zxi436zhwYTZAfyFaypMSS9Hn9+9x+4FbVOO5re/4QyQOj8
         U2vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305095; x=1796909895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rEFg3Phn8PwTeZ0Oj1ZS4IG7ZSNSxSIZ7kF8GTdWvvw=;
        b=SnM8tU0ip8zv/Doxp+ZOO+YMBOe4qyaJo51F1bx9JeVigl4kPfNYOdFWngBheErVEV
         whO9caVEESGb9+46AfTOViT+LKhzfdQxMHbzoBtSL3gLLp4igAmprWZTHE5ivatnJPI3
         u0SZ5d5Wwlc45ncQJOQwjau+RxtEJRaaj4r953uA7h+5B9p209FoBPrY/5CUq4/hUnFQ
         AF1zGX5H2NflrK9FmDgGlncGGVKDzUQ5r20a6j/RcIcf5RPMVROxM4g3us+vVBX4GlnE
         5m4uLl2zTyQh9pSQBuYf/HrkZzHCPDiSZbls3pFYzwNy0lvxj27AHT6wwIeMSCHfnYmG
         Eq0g==
X-Forwarded-Encrypted: i=1; AL+hErH2vSopIyu2hULGI+32Qdna47cvbq/YSRFxYa4VYgqQZ5bW748jFKlTAAXepa9HD6krPTTrsj/xGS0H1w==@vger.kernel.org
X-Gm-Message-State: APuU4Z/cY77gQkgh2RmmFM2tsde6QsCO2SVMj/AcfUz2mQBALoZCGxaU
	H2+hPFr9BMKMKku5i7w/2pGCzgjYWSArDRB7Eg3530dEUU5EclxqK5Pq
X-Gm-Gg: AZFdTZfhWOfzxZwZbbxB92E8zoZMjkA4/VJL3loMvdr4Waaz/c+xwlQ9QJiDSDvjncv
	+YveGaXUsfrhfH4TYFiBafj+aXzdNiwDbNw8AKyjBSinCn88rOKj0BqintZEcXQCEi83zor0UvI
	ZywH1ho4acvh1sdaji2uqYF4VLn4jDUaTODcFXr8Sr74C7JScQGrrLGZ49xgAN7gRh3oEgF49Qp
	BTRssxYVV0/zv5mQqffsxHFuLFgxUPCX34kBu+E6TByK7yaLYas9pNCz9/ViH1hgBW9VhDWoZnt
	0CJFB3lUqzl3tEYIOK9U12Csy2HVCSMz9aSJekLX15fmk4TEpvs9zXOSkwcGk8GvBjvHpadZKiF
	00ZnL0sOCgqL5pqKVwyQk5y+DPPSJwR887zyfpdWtBZQZDJ50nqbCL8Tl/EdGo+zZJJtOOeZIxM
	hR1+b7p7HzF/bbWaXgRNkE2G71U5b+JaBef9ANO6fClhja5QX+i+exLoe9P8QBd/neR9hjuDLIf
	sv0b9X7cUbhN3VOzQlnVhhHXRDwvJL0bQDnSg66dBp/1zrCmNx4kZZFh600vDa9SDATGRsxdLoS
	X3RcFnjn1Yk3ysaiizfe98DjfXTvptTlm3NsPgkZB9JNB5Rmf1OOQpyL6WQoOlpKkqUNVm2jNCu
	FUyySnBGgkBhY32NpuWE4uEw=
X-Received: by 2002:a05:600c:19d0:b0:4bb:65ed:b55c with SMTP id 5b1f17b1804b1-4bb88824b18mr853463135e9.33.1796305095318;
        Thu, 03 Dec 2026 05:38:15 -0800 (PST)
Received: from DESKTOP-BJ3EVC4.lan (89-148-88-41.pool.digikabel.hu. [89.148.88.41])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm79836155e9.3.2026.12.03.05.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:38:14 -0800 (PST)
From: Abdur Rofik <rofikcoga@gmail.com>
To: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Abdur Rofik <rofikcoga@gmail.com>
Subject: Re: [PATCH v6 0/6] arm64: dts: qcom: add LG V60 ThinQ 5G (timelm) support
Date: Thu,  3 Dec 2026 14:38:13 +0100
Message-Id: <20261203133813.3089-1-rofikcoga@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261125032802.8460-1-rofikcoga@gmail.com>
References: <20261125032802.8460-1-rofikcoga@gmail.com>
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

Hi everyone,

Gentle ping on this v6 series [1], sent on November 25, in case it got
lost around the late -rc window.

All review feedback from v5 has been addressed (vendor consistency for
the panel and touchscreen bindings/drivers, removing the board-level
MAINTAINERS entry, and squashing the new board DTS into a single
commit).

When you have a moment, could you please take a look?

[1] https://lore.kernel.org/r/20261125032802.8460-1-rofikcoga@gmail.com

Thanks,
Abdur Rofik
