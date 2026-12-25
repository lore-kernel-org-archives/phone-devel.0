Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165216;
	b=oPOKk3EAMXXjmzubXAg/r4k/qZWqRuOg+/fjnwEVD3y5bms/GcKAFcK6f3JjH8BsF5rZ
	 Qy/OgWDFpsVijSqIOKYAJRVoKAQZWkPh01hsk6tzMtCdgjUoyYhlqhB1zEeTYmTMQUf7l
	 C7t0Z+TrVtHjwXkiR5Z2asKNfCc6g8kD61O5Hkyp1b74UaIHfnDuHd7j2sdACxPkrMVlg
	 TLAkXTrwZdzSQTJTJrm81u5gvfiTQnPdXnEF++amiYh+wgbPb1g84Ocgp9ZAXbg1XZ6+v
	 r4vnt7vN6AgnFwT19EvzMktQttDRnmgx5QI20Uo1FOj50A2K2mEL5QnnbC10qe/MfeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
	b=d23c0DNoNxryJ7riYU1pgt0meYf8QcE8u0iSezJgfyjgtO64A0aULXVJanUuB2pao7eO
	 CFRj+m6J1CM88P0Bg8c1gMJM8KM0jay2ZYOn33ucr9hbHgU1b/ZpbTfbvPvxyrdSPuwqC
	 RODl5m0JNAN+eG+o1pHd73Y65t32UNWYxyNsJ2/N9VsK1paoK8zibqrjkUG+oHYH1E5Hd
	 NnOpTjdEb735qAwrjv6Ejqo2WosQ7dKE1/0fBUcoGLbxgpA4jNDYRKYBzrrtPRzUI+LPs
	 PBeKhtp2pI2raknn60iTktTWlW0j+1aJhiVYGWZnTZcAdskLOKmkFTIoXYoLyjXnVRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPE+iOvP;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 8F06C606A320
	for <phone-devel@vger.kernel.org>; Fri, 25 Dec 2026 02:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F06C606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPE+iOvP
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38adaf3b69aso3440132eec.0
        for <phone-devel@vger.kernel.org>; Thu, 24 Dec 2026 18:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798165216; x=1798770016; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
        b=NPE+iOvPkn19Txg16YTn1ARrUJtF1vYm1ra8ujlws82t0EpJ2ECu2pjS2RcUDlXRBR
         iYrPJ2ypBJ6KqhRel4hsUelwfNJx1zMVdvYfeHuakQesydUZqTmETDi0kgiCwCpRnnwI
         VgFc1UjBFaDAA8pXMzl2w9NJ8uNL3a/PoJaQ3snK9UqSMrDhXjyjHcLwRBSZB0pRfKoL
         y8+WmkD1q+pf1xJV89SPMyqsQ9+8fUyzt2xQOnuqZ84UGcfvajx8deAopPDU4yaMA/L2
         kJaIiV13tQZKH6jE4AR7OuXx2TMDTXRiwu5OyG8F6Z6BfzGXM4ZFRclbBgoL/VTzw9Vd
         nF6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165216; x=1798770016;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
        b=UTJVas/r+gWekGLXKZYZFufsTQrJDlrFr9VEGzTEbZSeD9rwfs7uoP3QCS0+qad9xH
         JUWBLxoa/DCGqO02xUk4d6DERgkUbrHKUvnwi7THyqjqs1oMNrurbF/aV+pwEZZpMkGb
         L2Sy2e8iFYLeqAnUrA2FzZWJijwNmBE5NMLATgMTs6hmpSbEHmIpWCJtCircWJfKy0pN
         fqkzZnFu83ReYyhfiR6YCXyQ3Q/QIyesjuze0EyEq4Db5dlPiyxhK6bXvahlJcJ95+Nq
         TEZuzPj+vpfHU/XYejvjbqVub/390Ob3/DzPMkacXI3SDn+FxwoLEBJZDCWMEUPerYKv
         doFQ==
X-Forwarded-Encrypted: i=1; AL+hErFe7W1xt+NsUMEK/Qciatjc/6kXINbcUSqp8t9d0TAv1BygDfKKmhK8irzWoTOQBXuTo+xkwm5Mco5XCA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEU3FNEPCnifWI5ScCeO/PckfSYjoPhONNG2LnbFXNa8R6ub6CT
	zxB9oIuVc6kBnxvfyU7cJ1uR5FS1oBV+aTiP+kY6X7u/FBJLS27xIiiO
X-Gm-Gg: AZFdTZdvRQ3c4UMDTj7X6ywefgne8X6QrJ0xFANi1M4Gjb09ow+GELdmKOPhy0+MMsx
	ZiGCpGvlFHllf9tbPnEUnS+yT1IcrKsjPUhgMMFw00y+sfWdhPjtjOYSUrHhUemTioZeWYIyO87
	wPQNw+/Yip+C9BXZa7tV2qk3OUi4OYQqIk3jV3uegxyOgct96qnzY0SliljkWRGTp5tQ37o4KKf
	6LbdiD78G0qWcSowHsLa66v7QNiWCtNqHXC5UpsPfIAQHWS2MkGemk0HOr+cPl223BOlb5sQX9B
	Sb0JnXnP8E0z+KVjtq9ruX3PCzwFYhKS87N6raF28pWAGD+HfhpvOBLkfNXhuUY6Vt35ynIbQeQ
	oB2O2ubkI6LIDu8fzp+1NVeNAG8YyHM3siMKqLwJE1Mu01/tA8if8tqtDts36ksMoGYbtWacBt1
	aXopa1gmXZUv/CWroVgv/E52A7xaGkCTZcE2G1JhoYSwLCb+nsDJ5ZdPWz9zWz4rbyrXYTPTDGF
	4HZObYN+8u/2y5vja/n6jdocPKvV0HOmVPsw6YfJ2YWrkrWpK/lH1A6eaxTEsClEv42FhlfLtF7
	7HGv26PTZPiS3ba5/Ospi1bHTx9Zo1cspmhlhq+2s1083UKJgHFIhZrAVLf1sta4vyhRG2SjxZW
	vgvP4F8dDlsVFLw==
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr14673526eec.30.1798165215484;
        Thu, 24 Dec 2026 18:20:15 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm62433701c88.11.2026.12.24.18.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:20:14 -0800 (PST)
Date: Thu, 24 Dec 2026 18:20:14 -0800
Message-ID: <a756e6e6795591a589584304dfa8ba9f@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	phone-devel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Guido Günther <agx@sigxcpu.org>
Subject: Re: [PATCH RFC 0/3] Input - Tap to wake for FT5452
In-Reply-To: <3e1eeb64-5db2-4c68-afdc-1c4992a08124@ixit.cz>
References: <20261104-ft5x06-double-tap-v1-0-5a1bd80449cc@ixit.cz> <3e1eeb64-5db2-4c68-afdc-1c4992a08124@ixit.cz>
X-Mailing-List: phone-devel@vger.kernel.org
List-Id: <phone-devel.vger.kernel.org>
List-Post: <mailto:phone-devel@vger.kernel.org>
List-Help: <mailto:phone-devel+help@vger.kernel.org>
List-Subscribe: <mailto:phone-devel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:phone-devel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:phone-devel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi David,

On Fri, Dec 04, 2026 at 11:12:08AM +0100, David Heidelberg wrote:
> On 04/11/2026 13:54, David Heidelberg via B4 Relay wrote:
> > Sending RFC just to validate if this would be the correct approach to
> > implementing the tap toi wake functionality
> > 
> > I've tested this patch, it does wake up the phone.
> > The second assessment is let device shell to react to double-tap input
> > device when phone is only in screen-off mode, thus the second input
> > device to bind to (when touchscreen is in the runtime sleep).
>
> Hello Dmitry,
>
> would you like implementation tap to wake like this or should I figure out 
> something else, or do you have a better approach on your mind?
>
> Your decision early would help, as for full testing is better when compositors 
> can handle this scenario with two input devices (when screen is off, but 
> touchscreen is not suspended yet and need to show unlock screen after double 
> tap, for example).

Sorry for the late reply. I think we should keep these two problems
separate instead of adding a second gesture input device and overloading
close(). When the screen is off while the AP is awake, the AP can
already recognize double-tap or other gestures from normal touch input
and decide what to do.

For waking from system suspend, we do not need to synthesize KEY_WAKEUP,
which also fails if the wake IRQ tries to read gesture registers before
the I2C bus resumes. Standard PM wakeup signaling via
/sys/class/wakeup/, like ChromeOS powerd uses, lets userspace decide
whether that wakeup source should turn the display on or keep it off.

What we do need is a way to tell the controller which gestures should
wake the system when device_may_wakeup() is enabled. If DT maintainers
are OK with describing this in DTS (similar to wakeup-event-action
in gpio-keys), a flat property in touchscreen.yaml such as
"wakeup-gestures" parsed via device_property_*() is cleaner than
event-* child nodes with linux,code and works for ACPI too. Otherwise we
can expose it via sysfs for userspace to configure. When unset,
edt-ft5x06 keeps its current wake-on-any-touch behavior.

Thanks.

-- 
Dmitry
