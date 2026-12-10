Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888760;
	b=Ab1PA19yP8WB2w6CSfQRAUDtl410TcLJZ+jhgyo6IbdT/ngGOM4ANzsd91JRk4Anuoep
	 z7z21YpQxG7XfTSRPTW0ewfz2IdQGzVbuV4KohCxr8kg4AYwYsqwQR9ZSydfM8FoNBBhK
	 EKqHLKtfQOFMOWD6NtPi1NJIdnkN5BgF/whC3OyG9BaEjsjwMViQkIUDs0uDHr6/wchMz
	 f9BOGQctMhej4KaD1KRKpG5winaCvu8k8tgOQTIrgJi2XFpfqcbo8b0yo6Rb9GVTiRfAJ
	 zMbkMHso0jEoZDzWXPK2OKpWydIYuEzpWbzQdYWd98Ayc8sMIddsJRkx9oM8KnbQA4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888760;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Pu5yNuTkA6Hb+mZAuOZDHzC7A5mcwPPY1Q2a2/3dvt0=;
	b=DtuLXbt6J3auG2Lkwt5hUeGSZMpxzJwN3sHz/HJNLkf83KeiXMnFRqAZIouf6AGz4LAd
	 btzOIknR5mzfyfCZATGRtlvhAYHucSL9pI5MfIpHmTeTAu48s03dax+Z28UXlXffssEh8
	 yH6l6N/eHPNjoGjO/ytWvbgrNkb2zEDQN1D+Y3x9fZ9Tp6virwbqXK8wYdOwnkGkNooAC
	 0jVjpa0zA74mJ7WpjHobqndm/bJT16eoBV2pD6YnUQVpjaxfkcL2d1iIrpdUh1pJDDpE8
	 s8ar1kVn/H7sy7Ln6jhT0wQROO7FK1S4fQ/dKbq+q3jPtavqJ2CPlIQsSyse/msesow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U79+PqhK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 430DC606A31A;
	Thu, 10 Dec 2026 07:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U79+PqhK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 599D11F00936;
	Thu, 10 Dec 2026 07:45:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888759;
	bh=Pu5yNuTkA6Hb+mZAuOZDHzC7A5mcwPPY1Q2a2/3dvt0=;
	h=From:To:Cc:Subject:Date;
	b=U79+PqhKt1xkPI7eyBYoTMpLHAOz36xWxIWMdAfiowLuphUkHZ+SqPrH3ZFmpw5RR
	 JUX83vgItzBaYGUJHNOv5LvwPnfKwgAD0xEzrtuWRCilIXNEKb1ITRGp1PUZc9FM0J
	 TtddGQBxQ1cSqTQK9nJybJqeBQivUWWPtY/+FbEHbHRK4APPfQWsgjayVAV843/GnT
	 9Mh7+zyu7NhU2SyjPD8tRec8aTCIEl5sJp+hKBXSUACBr7v6uNVTxnkPvZeragmHBn
	 kr0X5opKcxzcRnT/I+ntjfXyZ9wOFoY2SPmhEZkOqjQXaaGcsDEVHCbgsim7/hgZNT
	 yO7wwlWyZZqiw==
From: Eric Biggers <ebiggers@kernel.org>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>,
	Theodore Ts'o <tytso@mit.edu>,
	linux-kernel@vger.kernel.org
Cc: linux-crypto@vger.kernel.org,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] random: fix missed callback race in execute_with_initialized_rng()
Date: Wed,  9 Dec 2026 23:45:48 -0800
Message-ID: <20261210074548.49503-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0.rc0.2.g460126620f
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

execute_with_initialized_rng() checks crng_ready() and registers the
callback under random_ready_notifier.lock.  However, _credit_init_bits()
calls atomic_notifier_call_chain(), which does not take that lock.

Thus, _credit_init_bits() can mark the CRNG ready and run the notifier
chain after execute_with_initialized_rng() sees !crng_ready() but before
it registers the callback.  The callback would then never run.

Fix this by changing random_ready_notifier to a raw notifier chain
protected by a spinlock held in both functions.  This also removes the
cast to struct raw_notifier_head *.

With this change, callbacks invoked by _credit_init_bits() now run with
IRQs disabled.  That's fine, since execute_with_initialized_rng()
already invokes them with IRQs disabled when the CRNG is already ready.

Fixes: bbc7e1bed1f5 ("random: add back async readiness notifier")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 drivers/char/random.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/char/random.c b/drivers/char/random.c
index b4da1fb976c11..12428681ff695 100644
--- a/drivers/char/random.c
+++ b/drivers/char/random.c
@@ -87,7 +87,8 @@ static DEFINE_STATIC_KEY_FALSE(crng_is_ready);
 /* Various types of waiters for crng_init->CRNG_READY transition. */
 static DECLARE_WAIT_QUEUE_HEAD(crng_init_wait);
 static struct fasync_struct *fasync;
-static ATOMIC_NOTIFIER_HEAD(random_ready_notifier);
+static RAW_NOTIFIER_HEAD(random_ready_notifier);
+static DEFINE_SPINLOCK(random_ready_lock);
 
 /* Control how we warn userspace. */
 static struct ratelimit_state urandom_warning =
@@ -154,12 +155,12 @@ int __cold execute_with_initialized_rng(struct notifier_block *nb)
 	unsigned long flags;
 	int ret = 0;
 
-	spin_lock_irqsave(&random_ready_notifier.lock, flags);
+	spin_lock_irqsave(&random_ready_lock, flags);
 	if (crng_ready())
 		nb->notifier_call(nb, 0, NULL);
 	else
-		ret = raw_notifier_chain_register((struct raw_notifier_head *)&random_ready_notifier.head, nb);
-	spin_unlock_irqrestore(&random_ready_notifier.lock, flags);
+		ret = raw_notifier_chain_register(&random_ready_notifier, nb);
+	spin_unlock_irqrestore(&random_ready_lock, flags);
 	return ret;
 }
 
@@ -730,7 +731,9 @@ static void __cold _credit_init_bits(size_t bits)
 		crng_reseed(NULL); /* Sets crng_init to CRNG_READY under base_crng.lock. */
 		if (system_dfl_wq)
 			queue_work(system_dfl_wq, &set_ready);
-		atomic_notifier_call_chain(&random_ready_notifier, 0, NULL);
+		spin_lock_irqsave(&random_ready_lock, flags);
+		raw_notifier_call_chain(&random_ready_notifier, 0, NULL);
+		spin_unlock_irqrestore(&random_ready_lock, flags);
 		if (IS_ENABLED(CONFIG_VDSO_GETRANDOM))
 			WRITE_ONCE(vdso_k_rng_data->is_ready, true);
 		wake_up_interruptible(&crng_init_wait);

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.98.0.rc0.2.g460126620f

