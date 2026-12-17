Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797468048;
	b=GAoGZQKQh3GHXSaTKVM3ZBWAUVBwqIdgyxpNGPINqx730mBpLn9x5YVL4pVvx1sffAjY
	 J1ReI0XUSpEIcTxZs28WO5z2dQxav6EsgFSIyZ11kYtzNNcC0WIK6lvPe+qB2YRqBoV3Y
	 DhmmXOJIEMH/QdE4b4fnNhEQnZKVOe6tBPDNaavoPodZhpuwErxi9vfEs/xoeIZomJO3l
	 l0AX6MzjPeb/9yCa0hebb1rHYv2vDKoBmK/2faIrQlHP0RFcvZsx0tLXCrNb4cpTTZc4s
	 ubCsSBLRfV1a8gWfDjHxq53gyCfZU//SUyyh3u4TsrYy1qz7s4QHWzLvuZLmLacPnhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797468048;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4YkGxrUnTYBsSVRbfNV3JkugK+sFPQFeJEsal2TBxCc=;
	b=PM0Scxr0kfaeXYuLOr6aNpPEfG94MA2GGu1rGW35yyaZsPBj8vFntkx6JBqM+SQ4o6Mb
	 UREglPBWYEPrbnqnFYTeSsSoG6TQCOJ8tOfDo0oNKA4FCjR+f6gO9vN9iMIQhQ8qXzrT8
	 4l2SJ49wM4+0enyEtHajhefZa6dYU4JDzRfGVYm3ZRWuqR8W8Sf8yRcAF8VCt5yitLPI5
	 /rCo+iLn5KRt2zlF3GaVIJ64+UN5N9yLVKeHdo+nKrGSZicUqXIaC5GyjL/mG+8JkWa8Y
	 ouiVUdL9WcIMgDVHYpKR2PuJ3iWYzOdch38faEOkLofcnFaQgxx0Den1/2Hpt7SAQXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2Mi7iI4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB90606A32A
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 00:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X2Mi7iI4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF541F01567
	for <linux-crypto@vger.kernel.org>; Thu, 17 Dec 2026 00:40:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797468048;
	bh=4YkGxrUnTYBsSVRbfNV3JkugK+sFPQFeJEsal2TBxCc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=X2Mi7iI45l0z3zt6tIZ+5imVX/lPKEZGisilZQHqKeQDG2J+SJv8t6Bybs32eHtme
	 qYApgnLm4ClBgFMbYqUIxFtk34vjrq+t/lusG31V3yClnLUhbabLE0s4jlw9QRZAzO
	 dkycyfttEIPLIfQ+MkWbybuM9aM1uaScd0MEge8HGM3iriPSZV1bywgcuLlgJnLdNK
	 OKlJzeSp7bBe7gJtxQIGxkrEdz2zFIfnhVbfHF10ACtaAoY0sAG8SZPtRdQ5cVoVF6
	 HMqWlZz7Dieb2u51z9X2uis5DpHg3aqb2jPR1VuNyLqKPSu2TRRRQqH+8z5HFvKJWO
	 CcKGaMBU0Cp5Q==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94de109e147so28099485a.1
        for <linux-crypto@vger.kernel.org>; Wed, 16 Dec 2026 16:40:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF4WXVeFkvudt49pWIsjr713AKA3KOje8ayTrmen6q9+ud3zECf4TlCEsZt6qhqh0RtS6DTPwHWeDZ8jes=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJpl7N1NexaHgfgmiRqnEcoiwE8RaeagUIWjgipOCio/KlQec3
	y6HwhbiOXDGfKcP1AI3X4SWyvzVfg6Y0VzDBNuHQcayE3QehbozWO/vY1TzKcdRErpdoRFmAtc0
	OVF6e2/7prN3kOvo8pG4IEKAloBNt4lw=
X-Received: by 2002:a05:620a:29d3:b0:94c:a370:37e7 with SMTP id
 af79cd13be357-94e6d544992mr346177085a.23.1797468047262; Wed, 16 Dec 2026
 16:40:47 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
In-Reply-To: <20261215084216.426-1-kanchanapsridhar2026@gmail.com>
From: Barry Song <baohua@kernel.org>
Date: Thu, 17 Dec 2026 08:40:36 +0800
X-Gmail-Original-Message-ID: <CAGsJ_4wZ5mp7Uy=00QfymsYPei46CBYhk_owtDVBsECGzA5LpA@mail.gmail.com>
X-Gm-Features: Aa3M54oM7QlfI69jQJHVb9QMEezIFuS9eoLZzWn1YMIwDCUtInpOAKFhZbynjRo
Message-ID: <CAGsJ_4wZ5mp7Uy=00QfymsYPei46CBYhk_owtDVBsECGzA5LpA@mail.gmail.com>
Subject: Re: [PATCH v7 00/10] Batched zswap_store() framework with compression batching
To: "Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Cc: hannes@cmpxchg.org, yosry@kernel.org, nphamcs@gmail.com, 
	chengming.zhou@linux.dev, akpm@linux-foundation.org, linux-mm@kvack.org, 
	herbert@gondor.apana.org.au, davem@davemloft.net, 
	linux-crypto@vger.kernel.org, linux-kernel@vger.kernel.org, 
	rientjes@google.com, willy@infradead.org, senozhatsky@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 4:42=E2=80=AFPM Kanchana P. Sridhar
<kanchanapsridhar2026@gmail.com> wrote:
[...]
>
>  The batching framework established in this series allows us to make lock=
ing and
>  bulk-processing improvements in each stage of zswap_store(). One of the =
ideas
>  that has shown very promising results is to replace zsmalloc with SLUB
>  compressed caches and an RFC will be submitted separately for this idea,=
 that
>  directly optimizes zswap_update_entries(), where compressed buffers can =
be
>  binned based on size and bulk allocated from SLUB.
>

I think a major drawback of using SLUB might be the loss of the
compaction capability provided by zs_compact(), which allows us to
relocate compressed objects to reduce fragmentation.

So there are two dimensions to consider here: performance and memory
efficiency. It would be interesting to see how SLUB compares with
zsmalloc in terms of fragmentation under long-running workloads with
frequent swap-ins and swap-outs.

Thanks,
Barry
