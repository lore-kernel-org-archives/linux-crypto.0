Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797729890;
	b=w40Z1JmOrlZaGDTgnhn7Xj3M4/u6r0YBRa8AUSQsvxLaMN+kuYbx51sCDnpGNn3OLGSo
	 ita0csoGnjYqSAHvrk9yuL0xxfB3p7fAItDaT0eawcf52e8QbD8H2XxM5cyskT9aOzU+X
	 QDLw3iERwYT2UJ1VASPC85fLdFC2nrYpXofIieOs7L4y4uAG9ZLQPW6YRN9PlikK0jrqa
	 jQeXirfWQ5YxZWiIIhWW2vUPYDq/phQat88ENLKtWwJov0tiZgfdsp7f0pGRWEA0IytNh
	 9v9akr9AX8cA8KjEp+JEZvWdowoeWkVdhiIJsTQ5K9QnPrEzUIMyF9Y6g2ZZJR0UZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797729890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=HQkvPL3VNoHKJzNdzQjb++BQ+8tMfa6WfR5EiPbkl/E=;
	b=W5CVVQvt7o42AAO250imF1FvfyFP5m28kyfVXBPupzGaLsRHchWTHD/2ruT2QUET1jJe
	 82m5R+Hp9MzLntczyMmVWPXN3TA34xvWzctoFLOOep1E9lYHA62g+UJJ1QxcXDLoKQ+Ez
	 AsyN4XRAFN9nUp76z5Dk5dEH7vr/pnPim/cj3bGmHT1TaoJB4Z0aeSl6ZkDPIzAUcquW7
	 LyDBoDQD2Pl8Z8Q/d2yzpiU3fWE33RIRYVI06QSHoEgzUpRxnl21qWHgC7WpPGbdiGN1T
	 VbsD87tSsrM29n0KjH1t7lnT/XUvDwoEqwI5v8qtrZLefVC8DmXU7kELt0IHCdHiRlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaIXWFAJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDE0606A32F;
	Sun, 20 Dec 2026 01:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TaIXWFAJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D21FE1F000D9;
	Sun, 20 Dec 2026 01:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797729890;
	bh=HQkvPL3VNoHKJzNdzQjb++BQ+8tMfa6WfR5EiPbkl/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TaIXWFAJvoSZ1RzuDgMVPjt/x9EeJRHkMGKsoT7gtb5RA9Cc+RopXGc5/lS8BIdmR
	 NYaJdti5B67ddvITa1Mw/yDyQhZUm9HrnqBrtR/hTViB+ERzZyBfFmXSb2GfwaeYh+
	 izDeJy7CRmYFDfHemi+mUN7jkut98BufD0HxIhQExJOPFTIT1ODXs9kLEcfoe7IF2r
	 yLIFfvWgPdvp34kAtxkR2llfk4lK73qlLBOV+Oze3pJ/CkYpOrhBWoAQ7eVdv7kCdd
	 xvesAtdADDysEEAmlNRoJPmZzfKD5l4X/3rz/16VSh2F2nMZVgraNodJnE9pJVgtMO
	 apPq5GvpBFElw==
Message-ID: <sashiko-outbox-280000@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 02/25] tpm: vtpm_proxy: Honor O_NONBLOCK on reads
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
In-Reply-To: <20261220011037.1461168-3-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
 <20261220011037.1461168-3-jarkko@kernel.org>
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
Date: Sun, 20 Dec 2026 01:24:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tpm: vtpm_proxy: unpaired READ_ONCE() on req_len and state in
  read
--

commit a13c9c8f370e8af3f6273b718af751f3a4825000
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tpm: vtpm_proxy: Honor O_NONBLOCK on reads

This commit updates vtpm_proxy_fops_read() to check req_len under buf_lock
in a loop, returning -EAGAIN when O_NONBLOCK is set and re-checking after
wait_event_interruptible().

> diff --git a/drivers/char/tpm/tpm_vtpm_proxy.c b/drivers/char/tpm/tpm_vtp=
m_proxy.c
> index d5f6fb50e2be3..4b21106b2fd46 100644
> --- a/drivers/char/tpm/tpm_vtpm_proxy.c
> +++ b/drivers/char/tpm/tpm_vtpm_proxy.c
> @@ -76,21 +76,29 @@ static ssize_t vtpm_proxy_fops_read(struct file *filp=
, char __user *buf,

[ ... ]

> +		sig =3D wait_event_interruptible(proxy_dev->wq,
> +					       READ_ONCE(proxy_dev->req_len) !=3D 0 ||
> +					       !(READ_ONCE(proxy_dev->state) & STATE_OPENED_FLAG));

[Severity: Low]
Should the concurrent writers of proxy_dev->req_len and proxy_dev->state
also use WRITE_ONCE() to pair with these READ_ONCE() calls?

vtpm_proxy_tpm_op_send() updates proxy_dev->req_len with a plain store and
proxy_dev->state with a plain &=3D, and vtpm_proxy_fops_undo_open() and oth=
er
paths also update proxy_dev->state with plain |=3D or &=3D operations while=
 a
reader can evaluate this wait condition outside buf_lock.

KCSAN does not treat plain compound read-modify-writes as atomic even with
CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC, so concurrent updates to
proxy_dev->state trigger data-race reports against READ_ONCE(); plain
stores to proxy_dev->req_len do the same under CONFIG_KCSAN_STRICT.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220011037.1461=
168-1-jarkko@kernel.org?part=3D2
