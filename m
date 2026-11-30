Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059927;
	b=K1poQTdheyWijSvU/iYut8Dnl73xeoViBVT5csW+OaMx9QjcMaHn+Hrdf9HFZYjriy9Y
	 m+POGdZikItaz3qbJ8gjyAw1SdSYTAcI1duuzwfWn0mUqU/U5B2WRQrHmgGnjvJXdyf83
	 IpeubDb2YNiFjjc3wOQFJZ5w98V/VHraI9itTFxHcacvqDON3MVjlNKfYvKaUa2poNs0r
	 WnnHG8KQUuLAybsMf8yaVKS8u+JYIBWhsPOcrMLlEzVJbhPg1w0gCkdvDuiZ1Nd8WUKCN
	 x2luSK0nehnxHiG+jMzsz7oA14+AlnWl48Z0PfMqcUHfNxMd9vuu3G1aTfjmah6WuPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059927;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=;
	b=RSjnBH8CJiyMih1M2zbk/SaY4K+M6hrbAr9MQE/ZrID2g2twR1FzOnbKe/YaFjCI4QYv
	 FfTDWUPNoM1gqHmWh0+HyjO8nhxsjpl2C3niWHWVH+40oGdIlXQdUqxFwTBBYW2d1cMnI
	 LI6lYkbgeZag3D18O0ClTMFnQLg3qnUuvHHK1EBgsqRVSXNQcGrub08VT82d6XPqReLWF
	 nwyk0VyQhmMupoTRvmYLnUmLJmHrbfsGC+fitxdvAaOfqvQwLC/uQEAv2yCecK+xmS0wu
	 AYL8tnugIe9p66fTvXexSlP+coKQxjr24DNmLnzAMXNQFHqpi0clI4Nx514HqEtUSjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVdE7hjm;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0106F606A32C
	for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 17:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0106F606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KVdE7hjm
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-53ec9237600so4912872b6e.3
        for <linux-crypto@vger.kernel.org>; Mon, 30 Nov 2026 09:32:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796059925; x=1796664725; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=;
        b=KVdE7hjmH/SWisRd1tcfGCTbmg82YeUfWAI1siYwmTrgno79OryjCwl6BIuTRg4K7s
         woHa/FmLkUNwGCB0kPE9x7tL4eETMm9MxqOxmDePG9ZYcO7WCQ4JztuT/F6cisylyKQt
         CrfZYmPp1iSqFI53PsUER22EW0ZMfKmjJsbVnPW0I/d/7MEs8UjyZMIipvhucdE11gLx
         Hs6tz6lMoOGogU9VwEOT26nVIDS4JSITzPl2Kbuysv3KPjkDA5gLqFXefgIWGely3ckf
         w4CHpJUx7b2nxX28Mv68cl/aULgCb3PqqcVLElwqZP07mnDwZnDZUSGJZrLn1fUPA/cL
         49Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059925; x=1796664725;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTK+pv4kgiz19HANioQHjs6XXo3BrFTlLZJjBHBoN6Y=;
        b=kfghi54Pnt+TK6Bk+HiWccHy4Yct2c1ibdCLBLUJ+Rf3BifEiSu0neHh7CAJxiDJFb
         r6shiIe1YIT6RpHsML5LxzXIBYmLlaZdQr4eUiJWhoWZxVVrSozzY8YOnpd/2i/8ma2i
         LOq0TId16gDOxgDNXnC+jacd8pNH/VsbCHBUzERw9ROPI35qyrKHpgAFn7B417uX43ph
         /9fjrErgprCRtOua7oBNFKylI6GKXUeECF1s3ACZPWrvnonqHig4uAorz3MJMb5hpYIr
         XEfR5KMRRalc4Z5l88irnTgx58MWi9pHT81UxOhnugeLk9jIJ8HKQITWSMGdSwos9/PK
         2K0Q==
X-Forwarded-Encrypted: i=1; AL+hErEjrHCFgwR6iT+Zqaz/jtycp3WuesnNily88qb7x6n7A0vwjmqiDqAuF6APbwEvYpJOacFb/KZoMqO+EoU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ooh/L9eqW782JVRHxCvqY1bFh2nRRWhyYiUk5TBjZWOKoYeDZ
	jtRWQjOvmzSaFWbNOteJdAGfvEmjY5wQd5s6DJUXVp9Q5xchRTIwPcC0
X-Gm-Gg: AZFdTZdBNmDquVM65uDneIDhWfeXsL6Hq+ufd52NsPEox06qf+tHu6YZGmHZYIF1mPq
	FJvA7K9lpghF6Bnp21Dvnehog6EhdcaUNh6rG77Go9hqMk9ouuwIZt+wp7I6hIh7krHZCafzABZ
	EDkDPNhloSxAUXrmXFBLZ7DkY98wpenM1rh95XyRveUDgF3rAQz+2xvEwDk+gAhBwjj2WP92rX7
	o3C8VOuHiPuYLiz1nMl0d5nq1sjXNExjfaQLDTQJRk/88wh8cGVd1a1bq2nAIQhX+nejyGDzKQB
	TS9xRUc4U01AlsTN7iJtQosxXMN2S453OUewokJyoacP1Kmsl51q4iGScBrApOd3CDSKMQTktt2
	qfQSplKsFRBLWMR/6q57bA4mUV+mlGMJUcPpTH1zgZL0w6UC9pBByOKxmByKGwukgScx0g/jnUT
	OuSE4uBcp5jzpeUzoOdWFGu8yN9qrlzbD5KE4CYhpw+lCGypcu6LN9tlJ6x86hV/M10Gd9XkRSb
	CgDVCGRyuP1NxCfFurPxTY3c3C1H/p9wqg5IQsEX5t113pcU61ZJdtisxoTN6GJ3X9Zb3a8oeWe
	T392cGCvqdDuLWmPOVpkHssx/vMeYLSqPtuBcf32HfuPRKKPLbRz+EXTA81aOMnuhpP5xsUCKFi
	l/PHk07gkPvOhzPtUQVRt9lAEKKvkLg0YMnBse8bQoI3rQeXKo05RsPaJRw6T1poYQjWCNB3n6o
	+cFl++P9XYoTlO7xqeUnp3PSv2wt4AT8Ix+ZQLdKex06Dd0FnwBv+5hnnAauEG66J6JBAwPU2rX
	g4+KiW7I4X0cYA0sPNLpEXUOk0VLWJBkrZLOIE1xvDx
X-Received: by 2002:a05:6808:23c2:b0:53c:8f0e:ee3e with SMTP id 5614622812f47-57a0b34690bmr36084939b6e.36.1796059924721;
        Mon, 30 Nov 2026 09:32:04 -0800 (PST)
Received: from LRMS.tailf8556c.ts.net ([2600:4041:5046:1a00:5f0:920a:34f6:405b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0b10sm303355526d6.10.2026.11.30.09.32.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 09:32:04 -0800 (PST)
From: Jesse Casco <jesse.casco@gmail.com>
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: Thara Gopinath <thara.gopinath@gmail.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Stanimir Varbanov <svarbanov@mm-sol.com>,
	Eneas U de Queiroz <cotequeiroz@gmail.com>,
	Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Demi Marie Obenour <demiobenour@gmail.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Abel Vesa <abelvesa@kernel.org>,
	linux-crypto@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	brgl@kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v13] crypto: qce - split the crypto driver into core and crypto parts
Date: Mon, 30 Nov 2026 12:32:03 -0500
Message-ID: <20261130173203.84058-1-jesse.casco@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com>
References: <20261127-qce-fix-self-tests-v13-1-80b601792901@oss.qualcomm.com>
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Tested on an ASUS Zenbook A16 (Glymur), backported to 7.3.6, with
CRYPTO_DEV_QCE off: qce-core binds, the interconnect sync_state
completes, and s2idle still reaches full CX/DDR collapse.

Tested-by: Jesse Casco <jesse.casco@gmail.com> # ASUS Zenbook A16 (UX3607OA)
