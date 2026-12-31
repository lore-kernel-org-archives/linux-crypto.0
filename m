Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798739961;
	b=ndIT9tJOxNPp3yG/RqSMv0CSz4MnGpV6xmDlVjZ+R84SZmm2i0Hm9zht/tRYKiSM/N+m
	 Q8fyynzVVnW/vcgeFNtToaqXhJpd1xjFoYgg4xZePnuzwSMLCQ+5cxnC6xeBdHixBvUKq
	 4tfalEQvBVowMtzKHnorppuP/GEJ93U7Ny3acUdEGR/afmjynnRs7OMH3HHMHS1NnT1/9
	 0s4LWtY2PAHQgMomUhiCkgw048OgNQEpGekXZBHKYhA2DvGmQGm2zYAHMHi1+Caem/qpY
	 WT1oY0FySZ6uao2zxYqBPabqQVAN63insBlmPgJeMQZkVV42YncZkNXNIwrEvyAX6lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798739961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ijyS+xjPxO5NEsCAY4T8DZGegt1/Y57O/H6ZCegmAUc=;
	b=c0GBTtxdxpgEGYHCnKs9h1SD+4vdsKYWS+s5uqPIKvjscuu1/5knBpZDDn6K0q+YIinN
	 5F05EZViXzKZfw53w0Z4aT+7aJbgbtmkM/i+7slCkG4zQhLKzpxtQuFeh3vnXBErP0uG9
	 9JHTJtpYidcw87md/iBeHP+9FqOM7TB5gYES6ODDvuVO7Q7N3lmEH2GHFOizn888tKYHx
	 RUFOveD4kOEf6dXh6gJy2tRuhT94YgGuRELsTv4bWEh+fcbc8MS3clfdpZn8GlJWyLVdT
	 vh4b0BlyLm8WIAogGTqO0NFFNfddYCrcxd2HAHwQSr1KQK13mq9AH0ASQZeaU9uiW3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0TyDl9ND;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.133
Received: from mail-yx2-f5.google.com (mail-yx2-f5.google.com [74.125.224.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D12606A683
	for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 17:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D12606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0TyDl9ND
Received: by mail-yx2-f5.google.com with SMTP id 956f58d0204a3-681d486a0c6so2830131d50.0
        for <linux-crypto@vger.kernel.org>; Thu, 31 Dec 2026 09:59:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798739960; cv=none;
        d=google.com; s=arc-20260327;
        b=l1jzLZ5F1WYDSyk+8MqI+3nevM4vCWYmTlFlvI4dgkTi3ZBuT343prY0Su4YABViEF
         IJ9fNyH2wi1bv128AbhBVNiTRUzibuKDXICLjfme7YL1Iids377PJmdKWBXJms8CThcE
         KIsiCqqJCzj/QB5JuAfqwJNGP5RKnuoGqqqIJQqmzIH6GpEvqUDNsPyuODMBzLt5z5b8
         JrdtsjOSEwB12bfZuv9FrERINWAUqu5xg5b3Q6HQU7Ru7k8EJu7uILQNnZZCFWTRpe4R
         Y5XQvZQoUKRVmDAG/8bDXgsrQAC+TsjGNgUGstPYkvy5sS5s80niWhJ/HGKt0352xbtl
         Sr1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ijyS+xjPxO5NEsCAY4T8DZGegt1/Y57O/H6ZCegmAUc=;
        fh=sLhQFniNFVMn33W2JoZ2HA7mIEAsWtEDQ/cIEVsjwxI=;
        b=jGlw473q1D2yf5jjnjhv0aGwjj8Y04shMg81T3am4N6VL2GuqZa/P+oVaXXw0dtVWW
         2hSHm4YKlfrH2FkZhb/7t1j/Wn82qAuzEd4/2kNAfWRc+KF29pXbrUxapIA/M0YniAo3
         1hgb3e7ZBI9OSBZALVdPaSGRH6hVK0WIbnt4yM7Z3jjvQxI3wSl4iNsydgiQSJAJicND
         Ps2grIehQO1J/RrkrUb9aLRHsPjAg3yqHtUENLDKjdtd9OKSVzJvx7b+lVEVwcfjexd9
         0nJZxuuJ6dFlsNiUOhrUUIGmYCE3xn3eOR3VD0RUjsCcyCK0b4wl2cIL7N5+e6seesq/
         B+yQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798739960; x=1799344760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ijyS+xjPxO5NEsCAY4T8DZGegt1/Y57O/H6ZCegmAUc=;
        b=0TyDl9NDM9c/lMvWjTQeWF4pd5olQf9VkMeDp350oZU3wZfdgpkYFSmnuOJ5BL8wZq
         07MhymzPf7nSTY0oKl/hh49sHtuvOWY/2RJI5FeUGpElwmjf0X4c5/O+7tVUM38i1X6R
         YepesB6xZMFs0gln7+xcAa4XFAJRyXEiewmBe2wBfY5v0U2PAuhXMFVmyI+QHYYYnWO5
         QjcQxb7fjYyd6SuJ8BzQbU6XNCDe8w8wH5hVilCeRZVUukgPRez/D6IJnOJ7K6b7GsbM
         q4LjkPgBNgOkI2kE7XqAEUmpk621p0owNTDk3f0xzPE3KmKBa2w7fzyRLtoqrAp6iDb6
         Ys2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798739960; x=1799344760;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ijyS+xjPxO5NEsCAY4T8DZGegt1/Y57O/H6ZCegmAUc=;
        b=si7OadUrxp+2h3INf3msdtO+YLjOMND1brIDK7BPpOpXkm2NylDhM8AmJxMi2xiy6V
         j2/ZnkExujnXGPbJ+eieRfRMZdSSXiVKwkEzn2gXoNS4L0HOW96fRkaoeXYz5P98tDy/
         dHPlofskqZOhpwAy/85rpIG4dTQW8kuQzXoXSQcbuUcNJojdSVa9hS8kia1OTDz1Rl2X
         cAIfcgtthuJzQpxcXy9B6RGArwLlpxfh78msxD50BI9uM5nfJ2Utda4pQ9a0Hz1tbbEG
         WM+wByRJDtBmArE9NZAr0ICvo8k7rPSIShvG78CZz8zE9WDvhpYRy1TsIlpkeFV8GEWj
         IEnQ==
X-Forwarded-Encrypted: i=1; AL+hErEjk0s1eHGTBL+bQChNPgYrIWa0Kv8Jt7buJPJKQ/7kydl7g9ZfhJJBwmQNaJNQvF5qKzp/6rJJCZb+R+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7uCn0xIgZkSkhyyq2XFrz4+ZN72KgkVE79tChCu2ozbumARj0
	2qqpBDPcNsG4Duf+H//YybWQZrImVEMqD/IYLwj8QYOQSAZkHvXb4ntAasGPDY7BD1yRaVhXWWG
	KsHB0KOs4EazOlf8VURO7Gvr5bDfG2puPvSsx1DXGu7NZ
X-Gm-Gg: AZFdTZfu8t1nB6aOw2GGzGee1Z98pxpI5gFkJoS1XoiWUUgzoKc8d6wHR6NdNls3yf6
	SNhlvKBvVhA7Fed/1iKYO/UMRhu8X4LZhcxfbUTToyh65n60GzukskVrA//4/Wbusr4I6ZzhX0+
	M+PahAFUqHxtZaKO9dQBY9a7T99TIWhsZUoq1dun3RzllXxRpfkcF4eoTxwQiLnCLcmGEZ8WgqP
	IBtGLHVtZnTznv8mCQNBpx/r1L7/n4ss7GY93NzbJyJGwv7fjoJG+jZwyue9YzzBoiJcuHaFrxC
	esV4Hm2AjuTHjJBdgKRaUs4JMbCjMJGSXnaG0YZ4PehW/kY2hnrPm8AWoLJ/TWxq4uJZQCwiv+E
	SeA/kdE3wvyd8F+tXL1HhtBLWUDXWHHP/0pHk786DC5wQqaiT/rvTQSg=
X-Received: by 2002:a05:690e:12c2:b0:681:d799:90fa with SMTP id
 956f58d0204a3-6820eb7ec82mr7314504d50.83.1798739960381; Thu, 31 Dec 2026
 09:59:20 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230202921.2932-1-ryingp@gmail.com> <20261231093607.945029-1-maguicai@kylinos.cn>
In-Reply-To: <20261231093607.945029-1-maguicai@kylinos.cn>
From: "R. A. Yin" <ryingp@gmail.com>
Date: Thu, 31 Dec 2026 09:59:07 -0800
X-Gm-Features: Aa3M54qe5vrtfVMVL6W5pnWSrdkK4d5MFeUIPuBB8WqUjR0nfCZQw04MJ2qOfQg
Message-ID: <CAJZZNz2SA51M3Jua=mYdKPoGVc0KnEyqABfBWsLwbwmcwu7w=g@mail.gmail.com>
Subject: Re: [PATCH] pkcs7: Fix out-of-bounds read of indefinite length certificates
To: Guicai Ma <maguicai@kylinos.cn>
Cc: David Howells <dhowells@redhat.com>, Lukas Wunner <lukas@wunner.de>, 
	Ignat Korchagin <ignat@linux.win>, Herbert Xu <herbert@gondor.apana.org.au>, 
	"David S. Miller" <davem@davemloft.net>, keyrings@vger.kernel.org, 
	linux-crypto@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 1:36=E2=80=AFAM Guicai Ma <maguicai@kylinos.cn> wro=
te:
>
> On Wed, Dec 30, 2026 at 12:29:21 -0800, R. A. Yin wrote:
> > Drop the adjustment.  Well-formed indefinite length certificates are
> > still accepted, as the length already covers them.
>
> In lib/asn1_decoder.c, the constructed-type end ops subtract the 2-byte
> EOC from len.  pkcs7.asn1 matches Certificate as ANY, and the ANY path
> takes len from asn1_find_indefinite_length(), which leaves the EOC in
> len.  No other callback under crypto/asymmetric_keys/ adds 2 bytes for
> the EOC.
>
> Tested on arm64 KVM (KASAN, UBSAN, PROVE_LOCKING, PKCS7_TEST_KEY), base
> v7.4-22502-g19ccdec18fd37, using add_key("pkcs7_test", ...).  The
> malformed message ends with an indefinite-length certificate missing
> its signature; the unpatched kernel hits the 1-byte slab-out-of-bounds
> read in asn1_ber_decoder() via x509_cert_parse().  With the patch,
> add_key() returns -EBADMSG, and no KASAN, UBSAN or lockdep warnings
> appear.  Signed messages with a self-signed certificate, in definite
> and indefinite length forms, still pass pkcs7_verify() and stop at
> -ENOKEY in the trust lookup.
>
> Reviewed-by: Guicai Ma <maguicai@kylinos.cn>
> Tested-by: Guicai Ma <maguicai@kylinos.cn>

Hi Guicai,

Thank you for the review, and for testing it on arm64.

R. A. Yin
