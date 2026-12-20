Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797730037;
	b=KBWOMwKi1eStQ/MwSHCiNCwhiftIJt4Gv+xuoHd+Hf0pua6HBJ8O+c3YTVI6Z7xTGfk7
	 kRtzfdnhVnTYGmzWJdUxIr1n9bwQTEt26saU5SxTNWxshYjuRf+VM+UwoXJ8dWfA9yHAX
	 RsUufCxGSnAUY4CmDQ6KpkH6oVVyydMXwe5s9BlR6MXvF01XnCA7eQE13Vrv3WXzSv6Dt
	 GhbhAE3AA4Uz1loXX4LLQi7FRdQse+vULFNX3fQO5WL+ipmTpky2eaJX1Q/VRHhMcSRQ9
	 o6iCAO+ETzNBjTHgmU5UNBq/0dSLB/c27scUHGjfxqfB/afHvh6HmZ8BLOxkXoqiL/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797730037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VOgTDvR10svJl6DO5fUDPtfKUOAkwacHiQq+NDiP/6A=;
	b=0raldE1/6jtqh1GRUUYh22EyLVrlzovyLPN4z9kaX4SnfOiJUC5VeM+dP7D1O6lo8maI
	 xSfP9fkcYHmvLvR6r6uWEXXORlEVDVZKFqFIqC/DLx7+Fh4laEbqFLHQZtWPwCdhMDRMa
	 vJbBjXaQveh7mfb0/4jT61NcFG+jktYmKk521ecJrd/lBVFmLqResh0RV3XgsxzXLL/9U
	 O9alTGScK8SVXM8j32Ft43FiQy9L1zufJODXvnBLoi9y7zky8ghyI/1w2HC1L0GSLeYu1
	 I+CfxOU0nhL58ra2YrBJ7almxBX6AbmdRnWZFS3O0bIDUxSi+BOUfHHSHRa73rp1otw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDOkMe6T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6734606A333;
	Sun, 20 Dec 2026 01:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iDOkMe6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A471F008B5;
	Sun, 20 Dec 2026 01:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797730037;
	bh=VOgTDvR10svJl6DO5fUDPtfKUOAkwacHiQq+NDiP/6A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iDOkMe6TYC1FKLkxAbXmIpwaj0GJuJBdYjuSvnZ4Kgg5Pk75Sr+P2HOq6E+2x76fb
	 xGGydo/mXrQ35NRBvUtwmxzqKkOd0QlvCgWCSbjMAQ+vRtR5MV/Lxc4O1G/gl1iyCZ
	 gOK4ZeWZyDAF8d1Gr1WVwKj/6bvSj81PFCxTEsetdVJTv8XFisjY+s+cBLswthFADa
	 vii3aRYDt16tavhdXkZ/iUUgY0Vn3CuamsNzOlWfY7lFELctS0PD4/fxE+Y9P1YpsJ
	 8bjd1EnxAI1TRSVez5ErxleVf5KxOhXXUG7lIIddIK+hACdTXsZXauBDMXqU8EubQ/
	 RMtO5AHkMYrWA==
Message-ID: <sashiko-outbox-280005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 23/25] tcg: Move algorithm identifiers to linux/tcg.h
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
 Sakkinen" <jarkko.sakkinen@opinsys.fi>, "Jonathan McDowell" <noodles@meta.com>
In-Reply-To: <20261220011037.1461168-24-jarkko@kernel.org>
References: <20261220011037.1461168-1-jarkko@kernel.org>
 <20261220011037.1461168-24-jarkko@kernel.org>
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
Date: Sun, 20 Dec 2026 01:27:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tcg: commit message misspells TCG_ALG_ECDSA as TCG_ALG_ECDS
--

commit dd7bbdcd06cd67fe285f4cdf7d4d039998a7776f
Author: Jarkko Sakkinen <jarkko.sakkinen@opinsys.fi>

tcg: Move algorithm identifiers to linux/tcg.h

This commit moves the TCG algorithm identifiers from
include/linux/tpm_command.h to a new include/linux/tcg.h header using the
TCG_ALG_ prefix, updates callers, and adds RSASSA, RSAPSS, and ECDSA
identifiers.

Link: https://www.trustedcomputinggroup.org/resources/documents/tcg-algorit=
hm-registry
Link: https://lore.kernel.org/r/20261211203945.GL2497031@ziepe.ca

> In addition, add TCG_ALG_RSASSA, TCG_ALG_RSAPSS and TCG_ALG_ECDS.

[Severity: Low]
TCG_ALG_ECDS is a typo for TCG_ALG_ECDSA, which is the enumerator defined
in include/linux/tcg.h.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220011037.1461=
168-1-jarkko@kernel.org?part=3D23
