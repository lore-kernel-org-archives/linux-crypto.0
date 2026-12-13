Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797195347;
	b=E6/a0kUyHCYvqvg37zWmz6v85iyiYRommt7/GUgyuxynL4Dw3ij/dCOG6QBO3h1HOxBL
	 x+QmHC0AQJ4wwyg5hfh5JoZY1o8H9FweMOJIMxtdWa0UjKXRaqBrH3K7Q9fD07VbaL8VX
	 2H48t6rw3THWFJVbSthpBbNMUu3BnJ91LMlBXJxKYIR99dEPOEz9nQgSgkuFvYr91QobG
	 jEE+mUfq74/zT/CpCuItCu1r+4HE9hvHwwCcxsJrfvYtrQQDY7y3BKHdQ6TRWYrjvOzm8
	 WuhOiKPbaXaUEzvUg1IF9K8I5BZufqL3VIE9+vVu2hla0r0E4pznw8VNPJF/aHjwh0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797195347;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=LRu4nZKfKzGO1+8PConMYsBNZMiIyNG8voc48dpaEqc=;
	b=DQW0yQOG9bKu76nkQ+/0JpP9AK40JciirQo9yO6BYqFwW7gK5vaZ4meJxPKI0aAmcztt
	 t7VeNaIT4tR80L/drS6e3ytx4h2bFzn7+dJb4gB03jvkDOSgse9eslOcVm6FDC25Rkx67
	 lEW6YMj4O/0Hen5fsrK61lvlHOvsZoEog7RjmEWC+Ds+PH0e2LBdrn3OJ5fDsqAkExKBP
	 e+1YSQmPzz2cWfkJc303zZ8Rez3zUihAIIbyv0ql1rpBc/jZTOezJ3qNPNSzPgWdzhkwZ
	 J2Gr26ktDWRq1RpNxBI2utJfFkM+Pg/4lLsH7ko98wxKymCAlurfCh5o8igiaTOW1nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=GH9EoDS6;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9193B606A31D
	for <linux-crypto@vger.kernel.org>; Sun, 13 Dec 2026 20:55:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9193B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=GH9EoDS6
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jnbDl6Tt1zNkRG;
	Sun, 13 Dec 2026 21:55:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797195335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LRu4nZKfKzGO1+8PConMYsBNZMiIyNG8voc48dpaEqc=;
	b=GH9EoDS694AsivX/YmJfKoy7KG0iaXqoOqO8bioXzBxsLSrRaY0Y8yNPlMpjl5ue5p5oud
	61yIsiUu86kAJzW5v77zvGmqpVzCg29ssAp1Z38YoY55vuiUPaiQ1mkE+Sqfsj34mjFq8r
	b5f25rbkizUcSkUR7E/3uEAHHGK4rAJg1dmDtuAFn/jbhkjvu7FB0UDgKF15imSvdGAdC7
	rSmjYrHvnKvgzn+W71S0oIAb+0ZNjeVrpK28n7kt3efMhMLTqvb1tYSRDxP08LWQst1T3v
	kSe1xnPhVIWiMRaHt40pENBxwEKvgsTrByMaqmAaAfiyUwyMrZvJYUPHnSeX5Q==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: Ard Biesheuvel <ardb@kernel.org>,
	Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	x86@kernel.org
Subject: Re: [RFC PATCH] lib/crypto: x86/aes-gcm: Process short associated data in one asm call
Date: Sun, 13 Dec 2026 21:55:29 +0100
Message-ID: <20261213205530.3502123-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <c6d97756-32d9-43cf-b1dc-df5398c161d5@app.fastmail.com>
References: <20261129200245.146503-1-ebiggers@kernel.org> <20261205195107.181324-1-antonio@mandelbit.com> <20261206022721.GE362402@quark> <20261211222034.2106918-1-antonio@mandelbit.com> <c6d97756-32d9-43cf-b1dc-df5398c161d5@app.fastmail.com>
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
X-Rspamd-Queue-Id: 4jnbDl6Tt1zNkRG

Hi all!

On 12/12/2026 09:09, Ard Biesheuvel wrote:
> How about using overlapping loads and stores? E.g.,

Thanks for your proposal!

I ran your snippet as posted (on top of v1, replacing the byte
loop) through the same tests, together with the other variants in the
same session.

Cycles per one-shot operation (AES-256, 1420 bytes of data, perf stat
counts over 3M operations in a VM pinned to one Zen 5 core); in
parentheses the difference to the pre-migration code called directly:

                     decrypt                   encrypt
                  ad 8        ad 12        ad 8        ad 12
  v1           520 (+24)    522 (+26)    511 (+12)    514 (+14)
  overlapping  513 (+17)    512 (+16)    504  (+4)    503  (+3)
  8/4/2/1      514 (+18)    514 (+17)    504  (+4)    506  (+6)
  RFC asm      508 (+11)    506 (+10)    505  (+5)    505  (+4)

Overlapping loads perform the same as 8/4/2/1 here. They do have a
constant instruction count across AD lengths (1329 per decryption at
both 8 and 12 bytes), which is nice. Both leave the same part of the
decryption overhead: compared with the asm, 5 to 12 more cycles per
operation with retirement blocked on loads. In both C variants the
accumulator is updated with 64-bit stores and then read back as one
128-bit vector by gf128hash_mul_x86_fpu(), which can't be forwarded.

So closing the rest takes loading the partial block straight into a
vector register, as the RFC asm does, or a partial-block entry point
in libgf128hash as Eric suggested.

ovpn UDP tunnel in the same VM (receiver-bound, 3 rounds, library vs
direct calls): v1 -1.3%, overlapping -1.8%, 8/4/2/1 -1.4%, RFC asm
-0.1%. The C variants' tunnel differences are within this setup's noise.

All variants pass the aes_gcm KUnit suite and my cross-check against
the pre-migration code (associated data 0..40 bytes, data 0..1420
bytes), so the overlapping loads are correct for every length.


Cheers,
