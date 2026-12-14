Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231685;
	b=XI8wbZ3AzFQ/ao8haJf5T/O4Zwz9Q6UJpz5hpOtU8NVAGIbYr/wz6l6oUbCdMPCmCxWI
	 zzrh1OSdoMqVskFnfQ7UpjPVGqGxF2yKd9Ics6AQ4u47Uihbs4u+p6IsYd853m7JVkJW/
	 R02AgIMhWF/9cKLSRDwB9lrWpFqSzYm3VSw9Vio1oiwl5r/O8M3dB9obU882uESfAFdS1
	 cLHjpxiZ/XPPJmcyClhcEk/z4C7ug3aD4pgz8sQMbOl/pIuR3PXdruY3fVe8WYu7sxzj9
	 m0YtGrAli53ekurPqIyEic2+EmV+uzRmN6/2ezQ2+jOYIUKh8kChIvILv31mYt8rk2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
	b=AJP47GGjhWy4EcQgQMe05bg7Hsrf6PbRyuVB17U0OxAXfa6EK2F9M1WqumOQQjsyuqjU
	 xujWvDh4eA9ANWTTk0AC1Inb2n4LKPD3lWV7E7tG8zEePQXzPSLnDNhFHQ+PwvwedyXie
	 NOSpO+9wLE4e6vbAxQlkO0VbAeSYkpURlXtkIpNJp6qlpolYCcGPFB331W+R2MwgwSnVy
	 THzYNXdpME1OFhHMYAdU7+a/Ag9CvOht3wiUnvDvrVLjOnn1XWi9gb1o1kg59TBI4sFeG
	 ZVBjLtoJc1WrGZflJa5bK2t+n+MAv7blBOsaR2cWDTB/KJmKRRONZ+NCN+IlR9oH90w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRbS26av;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B08C4606A338
	for <phone-devel@vger.kernel.org>; Mon, 14 Dec 2026 07:01:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B08C4606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yRbS26av
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so1643135e87.2
        for <phone-devel@vger.kernel.org>; Sun, 13 Dec 2026 23:01:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231683; x=1797836483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
        b=yRbS26avSM3da2U7GM7seZACs9KKROvYagNp7tW5vgtDSN9JhoifzEtUG8RgXO9XdX
         YBUYqPzNe0NJvjsWi7xUAuYlxr9QGFIETB+TpAjFS5qLF6QJ8BUZJssyZAtVphhFPvhB
         pgHLGmG77lUJvMmh3i5VnRq7Wc2XkK8Zr7wPnZjzG20UKpXPedOSjSPQ1nm7KjV3w4jh
         XC19+MsqqE8MBgLTXMMVwLjFkdTYLB7AGNi2gmRnHYokqKEc6H4FaakEczY2AcikY1Wp
         6bIEitvqZXpU7OWD3z+81Xb1oXSQlL6xl4I2EwcsqUh9xx1YdkFaIITFMkwOmX2zPdtq
         CZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231683; x=1797836483;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yBGe6ww1FMTXKULAAp2t06KnuHCgbtz81IejHwhQqVg=;
        b=vcIBvWglPoaN+TkRdc3THHwrMIyXNnrJSku1efKxjt+ta8H+GhvpDF1l2zwsWR5hAP
         P0i1rrIsYRM2w6GYoMVeGIJe9Hxu8a1iasmxRtUoqi2SpGjXHxUS06jGGsSqCtoS1T9N
         OnAeZtR711QeBOOS8me34P1IxiOmX7AssWhzYE+gySUkjfarGBhuWWt/ZQYb/Ets3xLU
         AigJuBtKbRj3LIYXPNoZogTX9o251OIt4Q52QSCgbmKrFk85t+Q4UP67xZ+Nb7lC/y++
         5MstF+4si0c8WQQbS2+JoxGlFIe7R5OxxRvH6UKLSeozaqQopp9FzQJiwaqqghKXqVO1
         iz+g==
X-Forwarded-Encrypted: i=1; AL+hErGLjl+jwDRjM9JG4Ywd+2pmCAjimLS2uHuN3Nc7+1svbS4aD4FOVdQ2EVg1zNzPyHC/SyIJsm3Pbiz46g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHqQ593i0lBhl8ihL3clCxQp2Bk6B35IC+MWlBTvKq1++RjaqT2
	ABc0kJ0Ej61+PRDAgElL8FzUCmxVPOs+WUciSGofT/XTVBJW81lO2JXq
X-Gm-Gg: AZFdTZcaXrUmSUfuxIvY6S2I/dzPesiILhtmdoRycwibGAhPN8MtigsdrgLYZzyTgFj
	wibxk7DLehgdPXMaRwAP2LhXm3EFOhc49xvI9S+yJfDVhXvlzKB86bBCvpQkCgJm4JpuQQvjhpy
	cyo7PaZV0MNJHJS0XP4XKa8Fz9wZ/Z7PiL1HEE+W7QwOe4lh1350WcRSWOyE+c/6x3PIvNTuhq5
	885e5eHidXZBajg6IE52KsZOAcpuYiErAgGQT4rxEZjYo2/rqKzVMV/vCBoaQJ04YlhgWMFc9aP
	tcxfmCAwh1InZ8YX1ijlZz0KwcX8AExkMKOEzcRtyNgv/wv6rBINtxkADajxNdBC+hq38/NwMXm
	rt70eYhDi9vUMgsDPVhPst4F8Y7HRgGRShHEzauceNP4xhvRy/N+A45n6iWXJb7nzZH1XCjNAdA
	00ql7VwYwccKDkiuGIB5cydmtpOfAG0ZOAcJa0vm0ZdWPVfCsw+Jb8t6wxSrM3LkaCo23/qFOC/
	zfwuu6Pr2/fa12bpX0VNXrBcLqZ0PssivP/fxCa8NVSGrLgvwr68YicyLPF+dN7N1qABe2rjOtB
	vpgPp+JB5SQWYZJMoofgXzFJK5TFvQNxVvI5SK3XZzknf0GAIvYhAjui6PD2iNeAjw==
X-Received: by 2002:ac2:568c:0:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c516081528mr1346951e87.14.1797231682639;
        Sun, 13 Dec 2026 23:01:22 -0800 (PST)
Received: from localhost.localdomain ([130.61.107.245])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64d261772sm8309179f8f.51.2026.12.13.23.01.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:01:21 -0800 (PST)
From: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?UTF-8?q?Adil=20H=C3=BCsrev=20Tepe?= <tadilhusrev@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phone-devel@vger.kernel.org,
	crofts@kernel.org
Subject: Re: [PATCH v5 2/2] iio: proximity: add Imagis ISG5320A SAR sensor driver
Date: Mon, 14 Dec 2026 10:01:19 +0300
Message-ID: <20261214070119.1263046-1-tadilhusrev@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213234732.41342c2a@jic23-hlaptop>
References: <20261213234732.41342c2a@jic23-hlaptop>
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

On Sun, 13 Dec 2026 23:47:32 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> I'm curious, why no support for control of the thresholds?

No strong reason beyond keeping the first version minimal. The threshold
and the two hysteresis values are read once at probe from the vendor
setup table (B_PROXCTL3..8) and exposed read-only through
read_event_value(), so userspace can at least see the trip points.

They are writable registers and in the same scale as in_proximity0_raw
(both are the 16-bit CDC value), so adding write_event_value() to set
the rising threshold and the hysteresis is straightforward. I held off
only because there's no datasheet, so I can't state a validated range to
clamp to. If unclamped is acceptable (userspace can already write
nonsense to plenty of event-value knobs), I'll add write support in v6.

Thanks,
Adil
