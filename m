Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888726;
	b=p608d+jquKjQcgeD61A9aeeN9C+PP1IW0NI5OuI/0DOlvGVOhCePWqGZ6PXliel8bVtI
	 YpY9zF1LzGEx9Ae7gpcqv9z5+8oSjwJ81ffgSqU6bO7fcSCMR+svDQTef8asvGKK8jIFE
	 AzZa473L5zdCrFv8N3aNcHC5KfAT26wci5pNxgqoFbr88cQeCw5nbSUjdJ6UTcMQnaMV8
	 E7aIvzD5Mrk34Lmxa1f5zmozYoycl5k+WQswFQ+tdK8XiF/uu3LEnRi/rhmrXU3TTOj1L
	 ly7g0/4GJhmuPylruiHDmjvrTeXzn2rwLiu9L497Y3pcmDKYLCk4Q5DsTQlYasigEZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888726;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uUGHAboSwi4sA30wEPGZ2kV2pvUZQTCK6j0Jl/3Ws8o=;
	b=a8aXlbp7RI54TZAiUjrkU68k0aSktnUFmpA/zfNAJOGPU8N0e2lGTBlIXwhDIpgKmYHk
	 9Np36OFfZHdPWNyUbqVxek9QkchtYugSfVo2hUqd9wsPb51wGDmFMObNOfdw4UskFfQoH
	 FT/V4Aqw1Tvo35nWzNpzo1T19ca7PARDKnOE0wzdOpRgWMTbOPu/z312ESxREYNHhkDTC
	 ujBI/cS97mi/OyaRKbdrjvy/WXVSWJicMwjiraePZlnZEt38Zzf72JTjFxU7yQ7TKSlkO
	 T9Ep/evVXv/ro2KY0eG5/+9WDdP8VElEDP+sUyFwamKzcJLVKSLyLhmAqPflKp51ScA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LelaW4mF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA87606A31A;
	Thu, 10 Dec 2026 07:45:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LelaW4mF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E98A71F00936;
	Thu, 10 Dec 2026 07:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796888726;
	bh=uUGHAboSwi4sA30wEPGZ2kV2pvUZQTCK6j0Jl/3Ws8o=;
	h=From:To:Cc:Subject:Date;
	b=LelaW4mFBGL3Eb4WMqwkUDle0CV6BqDey29b0WMa5UJJqakyZ+korPNkhI8wmGjuH
	 NLT/07vQrYIs8Mz6LhxkAPV2EBrw7y7IrUGy80ZzQw0dyA8CVjeaxoWlR5YHvDG6mk
	 GatCbTO15AxajmViGHoF1UH/AzYlRi1F0u6muHsxb3f5OOJinNG5HfAE8tenKSzP7r
	 0VCF54+VncpSQiUs6kw3qhCqOe23Hn112QMWqdduVt29yX7i92cA9Isk1/9RrGEujs
	 LX/Maiw70ze05s2FVGexsRV4LxSlWz0vrqLvSPP5Zv5NScdwfmwO8aE5p8Zj+vhN7T
	 2TgsgFTK+zrgg==
From: Eric Biggers <ebiggers@kernel.org>
To: "Jason A . Donenfeld" <Jason@zx2c4.com>,
	Theodore Ts'o <tytso@mit.edu>,
	linux-kernel@vger.kernel.org
Cc: linux-crypto@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] random: fix cpumask buffer overflow in try_to_generate_entropy()
Date: Wed,  9 Dec 2026 23:44:23 -0800
Message-ID: <20261210074423.48917-1-ebiggers@kernel.org>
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

In try_to_generate_entropy(), timer_cpus is allocated with
alloc_cpumask_var().  When CONFIG_CPUMASK_OFFSTACK is enabled, this
allocates cpumask_size() bytes.  If NR_CPUS > 4 * BITS_PER_LONG, that
is based on nr_cpu_ids rather than NR_CPUS, so it is smaller than
sizeof(struct cpumask) whenever
BITS_TO_LONGS(nr_cpu_ids) < BITS_TO_LONGS(NR_CPUS).

If no housekeeping timer CPUs are online, the fallback path does
'*timer_cpus = *cpu_online_mask', which copies sizeof(struct cpumask)
bytes and overflows the heap buffer.

(This is reachable only with nohz_full= or isolcpus=nohz, since
otherwise all online CPUs are housekeeping timer CPUs.  Even then, the
kernel normally keeps at least one housekeeping CPU online, so in
practice this is only reachable in edge cases where all online CPUs are
excluded from timer housekeeping while the CRNG is still uninitialized.)

Use cpumask_copy() instead.

Fixes: 5d49f1a5bd35 ("random: use offstack cpumask when necessary")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 drivers/char/random.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/random.c b/drivers/char/random.c
index b4da1fb976c11..99ad1c5a748bb 100644
--- a/drivers/char/random.c
+++ b/drivers/char/random.c
@@ -1318,7 +1318,7 @@ static void __cold try_to_generate_entropy(void)
 			num_cpus = cpumask_weight(timer_cpus);
 			/* In very bizarre case of misconfiguration, fallback to all online. */
 			if (unlikely(num_cpus == 0)) {
-				*timer_cpus = *cpu_online_mask;
+				cpumask_copy(timer_cpus, cpu_online_mask);
 				num_cpus = cpumask_weight(timer_cpus);
 			}
 

base-commit: 07aa4b02beee4a457f4d96b3a26d1a51faa2538f
-- 
2.98.0.rc0.2.g460126620f

