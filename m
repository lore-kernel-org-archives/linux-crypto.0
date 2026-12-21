Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870478;
	b=VTrVq2Amwwx3VUYJq6/k03vHaWlUtd8KIMBsAT3AfbnuqMVpOM0x6PGm3gdbyRbHuSyp
	 3DYTwTERONEfL+h0wkn/KHxa905Xfw5u+RxtBjKqnpfLadJSB2P/TSZzRfFYySTBwApwi
	 4sEe5a6TmCMlbTDE9Q9mYKsqJcvdYvOeIJhtuYNiMiUBmD+kHeA2vKsSF+2YFLmGa4NDe
	 ClViyl4KJBWoYgH7GIySIO68FqMh3Gpt3nE07bmRPX/GisbVjekwCDz3FDLy2pnid0IHC
	 W7aBcEq0ijyt92Q3tdGund191onTaxql/jJ0Ybyg+KM9KhWV0aW7rQlP4TRh3Mr/K0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
	b=eSpTwi8Uk8kxiue4fASrH/I9DAQwFLfqQ6K72T4I7XaEqwTI4dlIBNQU0Ny5vtt3MQ2E
	 nv1GW390dJufs7tCxLwjwtyxDaMS4oiW4uzV1hlfNIxhTjhIe6MEtCrsOvPrveR/GVr0x
	 lVsTJkBhYZuNW6gJUatgZpAkOO9h40wOPZ+IwMT4vuz96QYuMWxHahpuEZm+bZuBAoJn8
	 kY44TjMRJl2xjYq9I1ssBy0ZsrA+FrV6uqn+ClJ/NqIF1syc0LV+IUbTMPUpUdJk/cwf+
	 IW0HqPWG2MT5ZKeWA8U3oxTVAX9HSxqIFdts9fKeMlOT1x7Cgc7+PgCMbmWL8jx0uZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrUK4meS;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B15606A31A
	for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 16:27:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IrUK4meS
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94c649bfee7so315727485a.0
        for <linux-crypto@vger.kernel.org>; Mon, 21 Dec 2026 08:27:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797870477; x=1798475277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=IrUK4meSyx7LpyNGvnRxGj3wWIpXVBQXL8TiUuoEqwTNhmc+id8Ho+sVulslBaFl+C
         5vJ4jPRuRaAMbrMIsAsBklSGdY5QzsM/XNmPBh8b0YhqJoncrehaQZkyLPLw17cRGiUV
         g9c62Pk9N+GNP4n9uo54HU3yJcMvkEyEPJ7l/BwyWfOesT2NaL++DNIhuztk/xyuWGiR
         z5QqcoBrQ1kIr7L/YnkF/WlJHt+QWtfwQxPod4i8dLqjZe8bowHbGxknZ02WWskvkKTy
         UNdQUlx4NQ1wYDaa1Ng54NWd6CmhzLfOvxvzpiHJAJi1itgK2yFfSXmALBq5/bJM/1cu
         nhcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797870477; x=1798475277;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WGAQuL3htxrM9SzoplSuecTRQP5j0aR5X95QUgRxbeU=;
        b=ylkF2nUnwF/sQ9GXk5z1xR/uSGOgJ2X2mJcVHt4jGLB0TUdorzRH5tiXCJuPQeQA2T
         8MyKiqvujmnZYydphqDO+4pcaSpYZzsP/iYWYyOZ7JSCeC2nCynCLMYdh8Bhumiv7iN3
         QXUSphYCqUsJVz2euJ1oRwZBfDm2hrMypFPZXKFP8uIiMDKhMSbhhDwc/8lLbmt5paZl
         5dEN7g53V6gtBtXpc3LtaDFuANCX//H/ys+ROA/KinnfM/aqGwOnLkB4eR/Z8m4wCRmQ
         eGiIJxeA4w1okQEuL9j8hqQuBIrl0B3p+/5RyjHX9x+UKpzwxA7w2y/sYxepn/xtwWuK
         gpMA==
X-Gm-Message-State: AB4q+uH8Juhdvmmw1K06WqpIYQLJTpyfnsz4S2R+6sXea7ikrYm0FU5s
	XFrXmOwg8Zkwy24v38GPomXxWsV8UOFTNLGH4qQBTL4eAyzzZIUJpUXGxJ0fnQ==
X-Gm-Gg: AZFdTZdRfmXmFQDadqFQXW9E7tUHSbg08YnT8UNyHJcFHwXfCTX+5WDun6Elcy/IVOh
	W2vWNMj6QZlu8a0aVa/k7hWk37TumIb8DxyRhdqdLCLXngnaiBQEgLQo1dnC5+p3XQhyf5YRHVK
	UQUHP8GADdplOBpsh/u3asMlNA9wPm5PUdOp6k12kKNwWXPuUbZrbcIpwsBqtQRahg07Cs1cuH+
	KRScjHOHzrX0QA6DlOemPsq5CKVu38sTnTwnri7Mpp3TR426H/Jr25U4FLeX3zHaTEnF6h/g600
	hBtIUzjYyRIzSGJAeYdVVcXNqY4QEB9MeDW+NeUsitSDEnh6jdzLaCp87LwQ+YMkUBsygHlHPTm
	VfU+AmzRTVi27KRZ/00dZ1liGS5VfTCeo3vXJqAX0bl0yvcDWFdr9zqVGpkomuff5MNyFFDaOis
	YsYlTw39YCbfCvsLxESRPZ2w6sMQPgx7xmZoq5jeCRdeGoENa05Rpek7ZxV4odGuErLpR4dOnmT
	0IBE7JFIAHgumqGZaetqUoHx5ABec0wFSxSp/wbYmZxIU+juZFMjelRZTbEKz+F5O15gJ5Xs3CJ
	L8horT5cH6I6A6r6Bya7379Dk0Cgo8vI0i2yZbYeYNnSgWM4Fb6AyO9Qu4OqtQwtCD/GSVGz3y7
	S/q1TdkNQYPFcKZtsxGaT3sF8Q5hkqA==
X-Received: by 2002:a05:620a:2414:10b0:93e:c12c:fbcd with SMTP id af79cd13be357-951ddf8e4e6mr1029275485a.73.1797870477470;
        Mon, 21 Dec 2026 08:27:57 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42d52bsm585142385a.19.2026.12.21.08.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:27:57 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srujana Challa <schalla@marvell.com>,
	Bharat Bhushan <bbhushan2@marvell.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] crypto: octeontx2 - Lock engine group teardown in capability discovery
Date: Mon, 21 Dec 2026 16:27:51 +0000
Message-ID: <20261221162753.15321-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221011846.19515-1-gyf161023@gmail.com>
References: <20261221011846.19515-1-gyf161023@gmail.com>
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

Please do not apply this patch. I submitted it without sufficient testing.

Sorry for the noise.
