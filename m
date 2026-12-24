Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798082536;
	b=y2aC/fr252dEbkHfQedNUOAa0KVmB8UMDLSxZeq+DtOyWFlxQtDezFQiXUH9EQjcwXJ3
	 qEP72cR9DPY1frTavMxKY+Wz3hOg9WdxIOAO+EG/KMGYrTIPEAuk6g7wPGaqlIHjGj35d
	 wFi0JmkG/j4MZRnEi0VSFOoGRsGz1r+t9FOc0lEZck0jWjfjo09JdqD4TlAZyURo4r8KV
	 6fhPQ9hCdEN+6mCasD5UMDe619IDePIv5sal1lVQGNK3YvHCi8besMDb84Drcz9wP6vUF
	 t7XcO47cAeObfzwvwvr77F+5xBLchgIOyKRopKP8tbigxsS18Rj+Qmt6Mg7g82FHK+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798082536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:From:To:Cc:Subject:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=lx6ucw21f09v6m+2BbDuPLfhGzZ+Y/eAsKSolJDVeTI=;
	b=z8vLqPHjdIA7UmAppaaPScLRDKcaOvWCWQRI9Kfa9iqAT9WoL9h5N811mFFmimeAW4pK
	 63OsEOLLe5f7vkStN1ReKj5KCAu7n26RZHyaNHtcRBWAqHpKcJMT9lx1cR73iRWEX44qm
	 mHXCXO1xDfTB4NTqbMYyZxwLupoGgKTtWlxZ0re5VQHRM28LmXt6joRB5ILukQrMlfFlp
	 9smOJr7otBMRlNnVwL0qyQZKkuFPrTWwHiPHc20/UO1/pDXsgZoQ+u73CN+pOJkPLXxzo
	 1Wy8uxHI0T9ELd68HGvEHRpC12o2gikWw6n9Rc5sAY9UhM0VVeAUlSlYC83qsAjkMvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMBXjzKb;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88449606A6B5
	for <linux-crypto@vger.kernel.org>; Thu, 24 Dec 2026 03:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88449606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GMBXjzKb
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38acbc73b74so2574123eec.0
        for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 19:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798082536; x=1798687336; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lx6ucw21f09v6m+2BbDuPLfhGzZ+Y/eAsKSolJDVeTI=;
        b=GMBXjzKbdgTBpep6ZjCA4oyyRj9t9ngGznatnM3/3qbPRZU8EdXFefQIMaXFnpFG+H
         kIAyKl8x/ZaGzMmZcegroQ4A1miG7DAo0UfmqjAmCYNgkSz8z6uHLX03iyDaC3Ug7vNT
         vEnp+HdohQvnYiVduq3gpdIROabhKGPTKOCDrO8Sy2VfeiswZiPkFxlAad+9di63WVr1
         epRQViA+M9xWH+WGw3TSNvyhh7WXQR98EUs226WHiKVddWLPrJGnC08RHqeWdvhU7QzX
         kIwerDUqGdeg80lFP0m7Rg7eliO8kyJNPbgrS4di68WzlrySNBwhEYEto8qHP3OjcraC
         7t0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798082536; x=1798687336;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lx6ucw21f09v6m+2BbDuPLfhGzZ+Y/eAsKSolJDVeTI=;
        b=PvPncwk+eRUwQT4XmhfehVu9Eqny3pMAY/aISl4wgvf+enUdTUSIYtTQ5Ef+r9WcYc
         Wn8dEMz+oIasJ2qcrWIIa7pYGOBLWP8zEBlLJZE9RxuwrFc9+b9SJ9XQglBB/tA337tq
         yh2OBu6YxfwGx0D3Y9K5uigqDyCZvzwUiVW+uE9RRSo6/K5b/I27aezMwEbsNE0Lt/3c
         XY9X2l7MlA20mIirqnP7oMzia5xjcjhE5LuCObyI6/G7aHjm3rkUfraXsUakqX2qGSe+
         eYV+/wsIaVeIgS50hyPI7xu2dkpkGAhdN6uw+SG8TG2rMCZko3XdoHAEknL+cGIhOgJJ
         yMCw==
X-Forwarded-Encrypted: i=1; AL+hErGM45UAFyf8AH5XPCOEJ0nEoGmD65mpg7G6qGVHx6qkUXiUBWumKuEvLGQhb04MxDx+crB02Xbgv19VGgU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9vMthJ808DXSPM+vmaT+hqOM4Pq9kEK88DHxBbjeMmZe1UwAB
	4mb3y+ak3ZJoYN67OXpvCBLcJ/ZdBgpAb24x+v5SYvVeRNtLTV21owJV
X-Gm-Gg: AZFdTZeWl17ZdHtc2Pkd8GOvvrb9dPlBFPXjZ5efNnzvtdXvpg+KjpgIZVdmCg4Qgje
	VQk/pRnpigDFK22Fh7zhAbjtuMX9nnmq5MAxr+1pXzgf8PZoR07PtEmdYwPq5Ba3Q/+Ue7ckpdM
	LC2+v07PhhtTmjuHXFviXYzDXNKUDe4ippnL24LmOfR7tbannjzuqbTxafLUhQDZ5tA5WvGkLKQ
	ErxCr7b7M7XspcGIOSzMXgadRsL1WHsrL7Qc0A45DxNCif36DhaqOKzMDbXcs9fbLTnUtrORmjp
	6Y2CvSgNRh60PaBzvRtPvTmcc7C3WbQcKLno9Ge4CFa4MxLJIcFw4yv/KVMMWO/3Z6+JVSDXZEI
	WoREf6tpTigo7hwDCxZdbT+1k5hK1qbiBylKXAcemOrjPU/5Pm65TmcfI3qrCusEZZt+KdrhBis
	O6JBql+LPEPABpLC7+vWcdE9cukSSdQxtChG8/v/LkQVIeks7x2GYt8F0HLHzNCUwefyvbqrYOr
	ika2Ts5+Cj6AIpIjvBUhfJ8eY9G3Fj62uTfK2o/39k0Xz7j/wioTERLUqhUT691V18Yq182HPHW
	p/HnDe3E8tE52mG2QTHq2ew8MO6KrEKyjDqnUqggIn1XpIn8ckQnA7wJQ/Y1ScY1VK2EBx6O3WF
	h4hQyVwDu9aIxjI3vn870BSMKMqGJ/AEpRZG1UnNd0St5GA==
X-Received: by 2002:a05:7301:2f85:b0:38a:9ce4:6c9 with SMTP id 5a478bee46e88-38b27905209mr12135254eec.8.1798082535537;
        Wed, 23 Dec 2026 19:22:15 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm816087eec.2.2026.12.23.19.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:22:15 -0800 (PST)
Message-ID: <6b2c8fe7.c3901ecc.1e4c40.5025@mx.google.com>
Date: Wed, 23 Dec 2026 19:22:15 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
 "David S . Miller" <davem@davemloft.net>, linux-crypto@vger.kernel.org,
 "Jason A . Donenfeld" <Jason@zx2c4.com>, Ard Biesheuvel <ardb@kernel.org>,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] crypto: af_alg: reject partial skcipher requests without
 export state
In-Reply-To: <20261223215654.GA2007@quark>
References: <20261223170155.75778-1-zhuruofan.zrf@alibaba-inc.com>
 <sashiko-outbox-286459@kernel.org> <20261223215654.GA2007@quark>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Eric,

Thanks for the explanation. I'll drop the af_alg partial-state patch and wait=
 for your lskcipher and statesize/export/import cleanup; the incremental-oper=
ation check can then be limited to cbc, ctr, and ecb as you described.

Thanks,
Ruofan
