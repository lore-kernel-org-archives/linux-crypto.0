Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729761;
	b=G2Ybnn6CKZXWmHhobvh4jiKDnejvx/v6wZ4+JI1iZmWe5DJeE+HqEkrXlUnKEy4Cfk48
	 iGiFl1o8AYm1sxWa9f/BJPWSQZDSHsXoCtfMG/VnA/k72r6ZUkl1wJnB3HlRXx84zMrby
	 ORLGLogYGbHdZdT4BkT9KwP+CPAxP430sNtJ8dywQCjLk/jE4ay9hXqQNIIjibHfSRofK
	 93531vpnTCFyBfpceN6mB7MnhmjXPC8tvWZ0kal6mWUW/6drLl6rMZUr9mpD/j8yB0aoG
	 Tdndmd20wK39ecykxnBeyI7HjSRd+X5NEaA94XDRKmUzKQWppQxmcwIyVySJY6VdUog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y4I1k6wkroLDK9katd3MYm2lrOWMIpGmjglMNodFVxk=;
	b=cT/q/MPtLiGUMJd4XzbCvIZPoLAE2eveLupaIgxTPjwox//QmT5cddLAVU/Zswb60fY6
	 3EC0j+prPi4sRx7xmtGf5ZUoizwwXBRrukopKSFc1rRuI+PhWs51j0XG3ydoYN6d0EUr9
	 b4DOuFM2hbn2UvfrTGNuN3GDRxi06ZcqenX8qOxpOGqHDreJR8DWEbvCx3TcDxHYgFv62
	 9Ho6iFIqdojEoHMg3TShatqgqwUy9mUO/YdA4kgPHSRnfdx6zgLxQSmy911zarwVYlG6q
	 Cp5fpg1KS5lHRDB7DDf504ffpmHX0BpC1lpiJTRQrpZnu2n1r/R4sb0/JLKPzIe0CVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onLuHcWk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BD3606A332;
	Sun, 20 Dec 2026 01:22:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onLuHcWk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3A951F000D9;
	Sun, 20 Dec 2026 01:22:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729760;
	bh=y4I1k6wkroLDK9katd3MYm2lrOWMIpGmjglMNodFVxk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=onLuHcWky/mPqD3lXxD/cbvemJy4Q75rnWMaOq0redrer5nyL7PXJo+NavMIhrEj2
	 KE27x5B3kRtpzugZVLA7Y2lT49a107e13yMQtnErelTAJzFsCl3iEFXgrZ5rgVqDaI
	 7kR8/3li3ppoH3XgxApO5lizMNQIZJGeFg5FWMsT8g5mdB/nqmWG7B+1FafeF/CZJj
	 4mElwFJ9BZn4BULbfHdfLOaVIKA/mB2E4DObg5huhWp4CbrbhFU5hQmpQr4MWU7g1c
	 mEvNfuUTJXkDyrvpc2Hvt0QqaEfrMD+8FH7z5tMDAvwGn/JT64nrBsJrkAgpVkR+y8
	 gH1y4ZaSfUl6g==
Message-ID: <sashiko-outbox-279995@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 11/25] tpm: Reparent /dev/tpmrmX to chip->dev
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: keyrings@vger.kernel.org, linux-crypto@vger.kernel.org, linux-security-module@vger.kernel.org, "Ard
 Biesheuvel" <ardb@kernel.org>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1Mg?=
 =?utf-8?b?R1JPVVAp?= <chleroy@kernel.org>, "David Howells" <dhowells@redhat.com>, "Dmitry
 Kasatkin" <dmitry.kasatkin@gmail.com>, "Eric Biggers" <ebiggers@kernel.org>, "Eric
 Snowberg" <eric.snowberg@oracle.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, "James
 Bottomley" <James.Bottomley@HansenPartnership.com>, "James Morris" <jmorris@namei.org>, "Jasob
 Gunthorpe" <jason.gunthorpe@obsidianresearch.com>, "Jason A. Donenfeld" <Jason@zx2c4.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Kees Cook" <kees@kernel.org>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Mimi
 Zohar" <zohar@linux.ibm.com>, "Nicholas Piggin" <npiggin@gmail.com>, "Paul
 Moore" <paul@paul-moore.com>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkgKElCTSk=?= <ritesh.list@gmail.com>, "Roberto
 Sassu" <roberto.sassu@huawei.com>, "Serge E. Hallyn" <serge@hallyn.com>, "Shrikanth
 Hegde" <sshegde@linux.ibm.com>, "Stefan Berger" <stefanb@linux.vnet.ibm.com>, "Jarkko
 Sakkinen" <jarkko.sakkinen@opinsys.fi>
In-Reply-To: <20261220011037.1461168-12-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
 <20261220011037.1461168-12-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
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
Date: Sun, 20 Dec 2026 01:22:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: commit message claims device_register()/device_unregister()
--

commit 6917a8cdf53930fbac03f6cb541e8481b404de32
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

> tpm: Reparent /dev/tpmrmX to chip->dev
>
> An open /dev/tpmrmX file retains the device, given the class device
> pinning.
>
> Pin chip->cdevs to chip->dev directly, and tweak the life-cycle:
>
> 1. tpm_chip_register(): call device_register().
> 2. tpm_chip_unregister(): call device_unregister().
>
> Signed-off-by: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

[Severity: Low]
Does the commit message match what this patch actually does?

Neither device_register() nor device_unregister() is called in the diff.
Instead, tpm_add_char_device() calls cdev_set_parent(), cdev_add(), and
device_create(), while tpm_chip_unregister() calls device_destroy() and
cdev_del().

The subject can also read as changing the sysfs parent of /dev/tpmrmX,
whereas device_create() still uses chip->dev.parent and only chip->cdevs
is reparented to chip->dev.kobj.

The later commit "tpm: Simplify TPM2 space setup and /dev/tpmrmX cleanup"
switches teardown to device_unregister(), but this commit's message still
contradicts its own diff.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220011037.1461=
168-1-jarkko@kernel.org?part=3D11
