Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004486;
	b=FV4TEZfbsTfGDB+nzMahozFj+3l+OVs62OhRZD+dWz7JMvRyf4/F4frLzr9QOuZ4mwJC
	 E8lAmigUKWWwNZmSAEuGDmvdanqISI7/r22xUzI/AbczDrnWl3aNQFFdkGVVCRbVIuf9s
	 1pFmYv3ZZyBTG0IQPM3hY87xwmmiooi+N9D1XzSnzLwk7Zgvm3CrcYZbnieyDvexvBVHz
	 Paqz8KnQtZUxDfIyayvk1BcuIjyBrCcLsQ+xhUWeXl11XMBVhnBsy08AL8/BWecMGq+SG
	 RNuwbA1TTxOLcntNhQ0aZheDkvRofMvA7jorXpj0jWNtWh2jQuTzJtQGcC/fvlwfweQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=9UXjYNnN3QGyad7dvgxrMv76jdpSICxCFTklvIqXHMY=;
	b=hbF2et85hWjs0F2g3525sIId8T1aryX5LEfmC70kyoo3q100upuQf1dbZfl2efloQlRq
	 cgqCyxZsBHRNGRzVmrL5wsH5Zz0BkUWhWBx7GTrzT4HPyCUTlBmF8kj1dgrhjgVLqbmmA
	 YqWUGdRyGWS374wMk4uUrHdM4DfWNHdm92mSQ2VO4K22i/XUyLkWa5e1Gtt4Vai3LuAA1
	 lQREjCr08Nz6jWL20ty9HGtA+27bbZQYB4Hj1cnDKBsmmEKeEGpjETTu5y3P+SInL1RL0
	 FMthzmcKwqBrHtDbQRojvXKX8HWFBxKHS0Fe3QKfduwDVZL90p75dhSojENO/7n1hhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LS4qogdx;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE9A6606A31A
	for <linux-crypto@vger.kernel.org>; Wed, 23 Dec 2026 05:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE9A6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LS4qogdx
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-586686806a8so1755333b6e.3
        for <linux-crypto@vger.kernel.org>; Tue, 22 Dec 2026 21:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798004485; x=1798609285; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9UXjYNnN3QGyad7dvgxrMv76jdpSICxCFTklvIqXHMY=;
        b=LS4qogdx2DDSTvOT4/BmVRxpWwBXSDfH0FyHMFftf07hNJTIbcm+GbJbQHQeweftmh
         G5t7z7HiMUVlnUfl3l01MNLG00tglZDBdNCoo7YxiwNepXOWTGbgrAZY6X1nubkSOqLO
         XPqnIa/nWlSM1xY+W84DP83aec7Bf5+NqGhANTcg8ywDAevuKFGgVxCrUkMXwcHhrXe8
         8Qja6yR9WQ+TPKSUiSAS1aaijIwnmjMVS5YjxRrj3e/4yPFEuvMmPJgkHAoBP70AJZae
         GFikqzha6esxZw1Q7k2A/jxhRGG4Qd2E/BXK4uv0tII4FfdMQQmRhWDf2YD2HcbRo9fZ
         Z3Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004485; x=1798609285;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UXjYNnN3QGyad7dvgxrMv76jdpSICxCFTklvIqXHMY=;
        b=dBZQoPtvFv8R9gkGK7WRbb2AjD6baiEQshNyt9d/tNLOnaKGG94CLDvc7/VQiNtmGU
         5pUC3ps6666Dqwv6opJHUWvqmXUphwN6u5N87SMvHhXM5zzkuSuwIvYm1FfxbFXlc4XH
         tXYpi0EvEl8/nlgYg+OaDJFzckw8krtbDTuh+dOXvOca/0Fz+Ns/3Ie9nB6+TNOYqOfs
         t0D4veeCMm1tbLa28svpU43LtlH5J4N6Ao6fnsKLmqdWjF4erW+ZGkp0WNHLw4dKmFgB
         P2Xx0DWEYOgwtDHN3XP8O7o9lNdotTajMqyB3FXCUhaDpcFjCEtYE3MuwTDV6hNUAcZL
         //1g==
X-Gm-Message-State: AB4q+uEeJcNNxvxb9/6oECcgf0Wpkn3ci873Ly6tgnkICED7AYnpI8vg
	vE9lnzo3ixhnNs8EjDtw8XFBV3bQn9YvZX2n/rf3GoIFcnUPon9qtJmk2bc9KecjXFN+sw+b1IK
	dLxQ4j/2JpFl2bOl4gM4OhrpuSiGiMymIp3VqLxjw5gpCoLR4IjfyNMrsl4s+Ksltbvb7Hd84+f
	PCUaLpVZsK+TsBeoNZ3Qs+H+WViFMevBtCweOOKezTjP+iQzlZzIIXJqSud77/E/Iuoj/e+zy2Q
	pE5
X-Received: from ilmp13.prod.google.com ([2002:a92:c60d:0:b0:555:7e78:dba5])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:6712:b0:580:3f5c:450c with SMTP id 5614622812f47-5899c4c0208mr3521762b6e.18.1798004484501;
 Tue, 22 Dec 2026 21:41:24 -0800 (PST)
Date: Wed, 23 Dec 2026 05:41:23 +0000
X-Mailing-List: linux-crypto@vger.kernel.org
List-Id: <linux-crypto.vger.kernel.org>
List-Post: <mailto:linux-crypto@vger.kernel.org>
List-Help: <mailto:linux-crypto+help@vger.kernel.org>
List-Subscribe: <mailto:linux-crypto+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-crypto+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-crypto+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223054123.173229-1-zhenwenliang@google.com>
Subject: [PATCH] crypto: af_alg - fix swapped poll keys in the socket wakeups
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-crypto@vger.kernel.org, Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>, Guicai Ma <maguicai@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

af_alg_wmem_wakeup() signals free send space with EPOLLIN, and
af_alg_data_wakeup() signals new data with EPOLLOUT, while af_alg_poll()
reports writability as EPOLLOUT and readability as EPOLLIN. Since
wakeups are filtered by key, waiters for POLLOUT (poll(), select(), epoll,
io_uring) or POLLIN (poll(), epoll) sleep until their timeout or an
unrelated wakeup. Use the keys of sock_def_write_space() and
sock_def_readable().

Reproduced on next-20261218 as an unprivileged user: a thread polling
an skcipher socket for POLLOUT (full send buffer) or POLLIN (partial
message) slept to its 8s timeout although another thread made it ready
after 1s, with poll() and epoll; with this patch it woke after 1s.

This problem was found with AI-assisted search for siblings of recent
fixes; I have reviewed the analysis and the patch.

Fixes: 8ff590903d5f ("crypto: algif_skcipher - User-space interface for skcipher operations")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
The sk_wake_async() codes are left alone here: switching them to
SOCK_WAKE_SPACE for free space would also need SOCKWQ_ASYNC_NOSPACE set on
the non-blocking path, or O_ASYNC writers would lose their SIGIO.

This conflicts textually with "crypto: af_alg - wake peer before sleeping
in sendmsg and recvmsg" (v2, posted 2026-12-17), which moves
af_alg_data_wakeup() unchanged; I can rebase onto it if it goes in first.

 crypto/af_alg.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/crypto/af_alg.c b/crypto/af_alg.c
index 097e20abc987..e961e6a693d4 100644
--- a/crypto/af_alg.c
+++ b/crypto/af_alg.c
@@ -877,9 +877,9 @@ void af_alg_wmem_wakeup(struct sock *sk)
 	rcu_read_lock();
 	wq = rcu_dereference(sk->sk_wq);
 	if (skwq_has_sleeper(wq))
-		wake_up_interruptible_sync_poll(&wq->wait, EPOLLIN |
-							   EPOLLRDNORM |
-							   EPOLLRDBAND);
+		wake_up_interruptible_sync_poll(&wq->wait, EPOLLOUT |
+							   EPOLLWRNORM |
+							   EPOLLWRBAND);
 	sk_wake_async_rcu(sk, SOCK_WAKE_WAITD, POLL_IN);
 	rcu_read_unlock();
 }
@@ -944,7 +944,7 @@ static void af_alg_data_wakeup(struct sock *sk, unsigned int min)
 	rcu_read_lock();
 	wq = rcu_dereference(sk->sk_wq);
 	if (skwq_has_sleeper(wq))
-		wake_up_interruptible_sync_poll(&wq->wait, EPOLLOUT |
+		wake_up_interruptible_sync_poll(&wq->wait, EPOLLIN |
 							   EPOLLRDNORM |
 							   EPOLLRDBAND);
 	sk_wake_async_rcu(sk, SOCK_WAKE_SPACE, POLL_OUT);
-- 
2.98.0.rc2.307.g244b56dba8-goog

