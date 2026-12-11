Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797027647;
	b=09AtQpcfgOkkoKZxx4dhZebo54cyvrb879cv2eL5uAmn5AUtErS0T+nLbWLsqBWS6PW+
	 Dh6hHlBN5nIvWabs0Qy7zpPUYLW2YSZlIFWZlabP76xWo0l5TVtmvZZLqyvT1ymoRABTG
	 01kGd31XVB0tonHRgUeCQU/GXcSzem2GvoEP7pqTzYdHyG0qZ4KZ/OMN9afGgQXviSh/d
	 wj8PxFu9NJ5FaEDrfseR1V1EnE1xpX3qMo+ASwj2bAwaVxp/o5fLsRUoo1lDZLqXtIWjl
	 j9P9yWU0x/+Q6VbLvnZxfcYmyiFfKafaFhqzh3Gmu/Lt0PQM+9timQmIwuGm3GWvvmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027647;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=9KH4Cp4GHwf8m42DIbwBDklbcbxxS6ZNWnEC+53N5oc=;
	b=LTk1yO2aE++Igu4e4cs4ZgzQVt1uZYBrvaGfHtJ8EPIl03S5DWpiEzJitc4w/0k8SbY7
	 L5ib4DegquawTxNpW7q3d93w9SMjNOwQuWitpEf0zVtJw/RtOntKfreTSaEMyrQs1Jg7e
	 cb25hWJLFq4XR8ACDKZX60qRvwhXGARHmkhSTsQiXC9YnCZbQAX6Z2V67h8BXC1BK63Mg
	 eL1FAJa4Abna+ujIlbDZIOHHHMnizoWKo7tleL81jReGgxVzY6WAZWKPj6Y7QbtZznBy2
	 6qJnMhG7jICEKpvNVUg5vUgtZ2GyIYqRUZ8ub/y1IGPeZ8A7knV8BXr6JZAe6nKfQnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=xR+RSNVU;
	arc=none smtp.remote-ip=195.10.208.55
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org [195.10.208.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C771606A31A
	for <linux-crypto@vger.kernel.org>; Fri, 11 Dec 2026 22:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C771606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=xR+RSNVU
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jmPCm1XYWzNknq;
	Fri, 11 Dec 2026 23:20:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1797027636;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9KH4Cp4GHwf8m42DIbwBDklbcbxxS6ZNWnEC+53N5oc=;
	b=xR+RSNVUOxhl9oSPsUQ+oMTK8oSYh/JFBa8suaNf0gTlu0Qr+kjrUR6VxAwaJ0jO1Cnc76
	SPHvdZRyUmWo496+anx8VAg2dN0wvYvYN8TsCysePYF9NUPjzEozcLKZ/26opdenfO/PUp
	X4pDv7lj4OsGofzwumXtuOeaVOlJPKY7OIjLSYzuvATWrcBoJ+346dUQZ+ODtfL5FJiYXU
	DvBQ6IhRzoUci5gfVTGTlRbnFZ9eoWIAxTRToNCuuQsNpnNgDBFQ6x7ZkqS836QfPAdj3P
	s0H40FBUDbC64oRVar9PErrzvoAneRfaM7Hzv3uZicXbnwQwx7f5ujDjPh+XFA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: Eric Biggers <ebiggers@kernel.org>
Cc: linux-crypto@vger.kernel.org,
	Ard Biesheuvel <ardb@kernel.org>,
	"Jason A . Donenfeld" <Jason@zx2c4.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	x86@kernel.org
Subject: Re: [RFC PATCH] lib/crypto: x86/aes-gcm: Process short associated data in one asm call
Date: Fri, 11 Dec 2026 23:20:33 +0100
Message-ID: <20261211222034.2106918-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206022721.GE362402@quark>
References: <20261129200245.146503-1-ebiggers@kernel.org> <20261205195107.181324-1-antonio@mandelbit.com> <20261206022721.GE362402@quark>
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
X-Rspamd-Queue-Id: 4jmPCm1XYWzNknq

On 06/12/2026 03:27, Eric Biggers wrote:
> Thanks.  Yes, I'd like to optimize the 1 <= ad_len <= 15 case a bit
> more.  That was intentionally left for incremental patches to avoid
> bloating the scope of the series too much (as the libgf128hash arch
> hooks currently handle full blocks only).  So, thanks for taking it up
> already.  It likely would make more sense to have it be supported at the
> libgf128hash layer, but I'll look into it.  Another option (which would
> be much simpler, though not optimal) is to simply replace the
> byte-at-a-time XOR loop with a 8 => 4 => 2 => 1 sequence.

Yep, makes sense.
To help with the choice, I measured the simple option (diff at the
bottom) against v1 and against the asm in my RFC.

Cycles per one-shot operation (AES-256, 1420 bytes of data, perf stat
counts over 3M operations in a VM pinned to one Zen 5 core); in
parentheses the difference to the pre-migration code called directly:

                     decrypt                   encrypt
                  ad 8        ad 12        ad 8        ad 12
  v1           520 (+24)    522 (+26)    511 (+12)    514 (+14)
  8/4/2/1      514 (+17)    514 (+18)    504  (+4)    504  (+5)
  RFC asm      506 (+10)    505  (+9)    505  (+5)    505  (+5)

The 8/4/2/1 sequence gets encryption to the same level as the asm, but
recovers only about half of the decryption overhead. Compared with the
asm it executes ~36 more instructions per decryption and spends ~14
more cycles per operation with retirement blocked on loads, which fits
the 8- and 4-byte stores into the accumulator being reloaded as one
128-bit vector right after (no store forwarding).

In an ovpn UDP tunnel in the same VM (receiver-bound, 3 rounds, library
vs direct calls): v1 -1.1%, 8/4/2/1 -1.1% (-0.5% without one low round),
RFC asm -0.1%.

So the simple version is a fine first step, and the rest of the
decryption gap goes away once the partial block is loaded straight
into a register, which a partial-block entry point in libgf128hash
should give as well.

All three variants pass the aes_gcm KUnit suite
and my cross-check against the pre-migration code (associated data
0..40 bytes, data 0..1420 bytes).

Anyway, I'm happy to run the same tests on whatever you come up with.

Cheers!


The 8 => 4 => 2 => 1 variant as measured, on top of v1:

--- a/lib/crypto/x86/aes.h
+++ b/lib/crypto/x86/aes.h
@@ -610,8 +610,29 @@ static void aes_gcm_process_ad_x86(const struct aes_gcm_key *key,
 		kernel_fpu_begin_mask(0);
 	}
 	if (ad_rem) {
-		for (size_t i = 0; i < ad_rem; i++)
-			ghash_acc->bytes[GHASH_BLOCK_SIZE - 1 - i] ^= ad[i];
+		/* byte i of ad goes to bytes[GHASH_BLOCK_SIZE - 1 - i] */
+		u8 *p = &ghash_acc->bytes[GHASH_BLOCK_SIZE];
+
+		if (ad_rem & 8) {
+			p -= 8;
+			put_unaligned_le64(get_unaligned_le64(p) ^
+					   get_unaligned_be64(ad), p);
+			ad += 8;
+		}
+		if (ad_rem & 4) {
+			p -= 4;
+			put_unaligned_le32(get_unaligned_le32(p) ^
+					   get_unaligned_be32(ad), p);
+			ad += 4;
+		}
+		if (ad_rem & 2) {
+			p -= 2;
+			put_unaligned_le16(get_unaligned_le16(p) ^
+					   get_unaligned_be16(ad), p);
+			ad += 2;
+		}
+		if (ad_rem & 1)
+			p[-1] ^= *ad;
 		gf128hash_mul_x86_fpu(ghash_acc, &key->ghash.k);
 	}
 }
