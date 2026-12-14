Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797211338;
	b=t4lRAF1N1JAbQiRgdjUON7oSrtOONl45gqFrY2f/UX6nn7FgS/H30A/oWnnRArks1YU5
	 0Nsv9ApLk1UQxZzF0ud2FKO5slem1tKefmgPtFn2ul+rbyJ5FXCfQN6K6VbpoEAOCj81c
	 NX7qMlrksy5+bu6j6WePzoyCe7z2j5N6zYzcf5IyEiojcFQ+H6WDtUcc761HqOulXY1RK
	 cOT8buxHfps2bDVv7ITEMU8LgOOZRQI+Mrrc789pDMOdmhHPgEg9NmfuGyGxXlRaVDhlJ
	 w5gl54sGqjsySuORdA5TJgUxnQDwOhVwwnW1ByUvZzabJ1jSU8Lwd8HjAUmGyT/A0Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797211338;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=yEVuPtctuJlDuFoauh7/6Vim0iJN+79A2z2Qitad/9Q=;
	b=WGXKT1jzHMDYKUc4niGBF7xaFSjPEflUqJz1BbBUV1GHxmeq4tgvU6J0zlXirDkaCCe4
	 Sivs9GU/laOWJSKLFjRWJ+YC6zYAgdMFaC+j20tStM+WhUVdX1tpvJUXRJ/TQ6PVBHGEN
	 uRkVLDBxzWXwBf+ROqr6q+dQf+9yeq8MUaObjw3AAiHcSYjDguMYySyAy0CV+OUiUYDCc
	 C5cYsz7tavuwplF2emXUfFP5ghudtcb+HCeHkVxjCwu3gzzOVZKKuPFG8wTumCZAJTh+8
	 YzuyriAdzjMNfmvVowY/cT9aQQ8FC9hBj7I866V1pnnIdMRI0Nu9ZZ3LWnV8NcYnE0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtKT9+DA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A1B606A327
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 01:22:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtKT9+DA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B1B391F0156C
	for <linux-crypto@vger.kernel.org>; Mon, 14 Dec 2026 01:22:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797211337;
	bh=yEVuPtctuJlDuFoauh7/6Vim0iJN+79A2z2Qitad/9Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=dtKT9+DA51YkqQUSiZJxNonjQQ+cC2MUGlQrmwQrXz4K9iD9oJzEZ50j+s1Ro8TyG
	 WlX3CKH85vA97SSJa+sm2PzsWjvOu/G353AWSyGz1EDm9DuyAwEoluSQJ9QC1AimpQ
	 E/kiElHjePW/lWba/kXGnQTPvXuS41CCwjuDgwYVcxtZ36bBd26HVIUvPXQWRaQ8PL
	 MVnLn0d8uDo2kg4mbKXEND8gF9utus40sHNelNyPuglLHI8B/4s89Wqj/78ppIvvR4
	 4DxJeBxvu5XwcWLvP/cc5kGey012FiKBNjYSd4ritZCXMaYtiOiCJp7joPdGME0hc0
	 L0zmnApWUUXsQ==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be3cff0f6cso2568616e87.0
        for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 17:22:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEpTdI92vRtQ6O5fY1Al3UPk66lHzZ8F94W69BAQfcPDbHoZktBoPfSLHx+8tY6djePQ7tID/V6L0W6cBk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtMwaxspATrrz7xWmxVjATrbK07tfTjPxFmvZ6JTvdKUTNhV+D
	hESN+Jl3/QQahs0cFjBswGPttFLkGjsduuRIDQ5wMBnGJVJZYstuVUxMe5siWjhYvFNnELfabCp
	axj182DuWh0Izc3ehaeL1pQPaPfBd/Y0=
X-Received: by 2002:a05:6512:4020:b0:5c3:3b1a:1c9 with SMTP id
 2adb3069b0e04-5c518977679mr952546e87.50.1797211336218; Sun, 13 Dec 2026
 17:22:16 -0800 (PST)
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAOuZWzyunL4L8zO0vd+ELBshg9fSEWx5ke6AAwWmc9JhzqZz4w@mail.gmail.com>
 <CAHmME9qm7u26WBDoDd9UYDGi7auiwQsYmnhtRefT5mGXifWzDA@mail.gmail.com>
In-Reply-To: <CAHmME9qm7u26WBDoDd9UYDGi7auiwQsYmnhtRefT5mGXifWzDA@mail.gmail.com>
From: Xiubo Li <xiubli@kernel.org>
Date: Mon, 14 Dec 2026 02:22:05 +0100
X-Gmail-Original-Message-ID: <CAOuZWzzoCQSFO6=Mm3eqQBNnoRBEhtOSHErjatjrrN3SNvXkiw@mail.gmail.com>
X-Gm-Features: Aa3M54qPQ2du075QcAunqEn5s-Fp5rjWseY54QiKI1l_wpqPID4jjfH4OV8yQko
Message-ID: <CAOuZWzzoCQSFO6=Mm3eqQBNnoRBEhtOSHErjatjrrN3SNvXkiw@mail.gmail.com>
Subject: Re: [PATCH 0/5] ML-KEM and X-Wing support
To: "Jason A. Donenfeld" <jason@zx2c4.com>
Cc: Eric Biggers <ebiggers@kernel.org>, linux-crypto@vger.kernel.org, 
	linux-kernel@vger.kernel.org, ceph-devel@vger.kernel.org, 
	Ard Biesheuvel <ardb@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Ryan Appel <ryan.appel.333@gmail.com>, Chris Leech <cleech@redhat.com>, 
	Ilya Dryomov <idryomov@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jason,

On Sun, Dec 13, 2026 at 1:59 AM Jason A. Donenfeld wrote:
> Based on the recent rumors, it seems like X25519 might not be the most
> appealing thing to use in new designs.

Agreed.  X25519 and X-Wing are gone from both the Ceph daemons and
libceph.

Thanks
- Xiubo

Jason A. Donenfeld <jason@zx2c4.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=8813=E6=
=97=A5=E5=91=A8=E6=97=A5 01:59=E5=86=99=E9=81=93=EF=BC=9A
>
> On Sun, Dec 13, 2026 at 12:54=E2=80=AFAM Xiubo Li <xiubli@kernel.org> wro=
te:
> > - Groups: X25519, X-Wing
>
> Based on the recent rumors, it seems like X25519 might not be the most
> appealing thing to use in new designs.
